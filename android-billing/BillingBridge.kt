package com.neonstudio.neonshatter

import android.app.Activity
import android.webkit.JavascriptInterface
import android.webkit.WebView
import com.android.billingclient.api.*

/**
 * جاهز للربط مع MainActivity.kt بعد تنفيذ `npx cap add android`
 * أضف في MainActivity.onCreate():
 *   val bridge = BillingBridge(this, bridge.webView)
 *   bridge.webView.addJavascriptInterface(bridge, "AndroidBilling")
 */
class BillingBridge(
    private val activity: Activity,
    private val webView: WebView
) : PurchasesUpdatedListener {

    private val billingClient: BillingClient = BillingClient.newBuilder(activity)
        .setListener(this)
        .enablePendingPurchases()
        .build()

    private val productIds = listOf("emeralds_500", "emeralds_1000", "emeralds_2500")

    init {
        billingClient.startConnection(object : BillingClientStateListener {
            override fun onBillingSetupFinished(result: BillingResult) {}
            override fun onBillingServiceDisconnected() {}
        })
    }

    @JavascriptInterface
    fun purchase(sku: String) {
        if (!productIds.contains(sku)) return
        val params = QueryProductDetailsParams.newBuilder()
            .setProductList(
                listOf(
                    QueryProductDetailsParams.Product.newBuilder()
                        .setProductId(sku)
                        .setProductType(BillingClient.ProductType.INAPP)
                        .build()
                )
            )
            .build()

        billingClient.queryProductDetailsAsync(params) { billingResult, list ->
            if (billingResult.responseCode == BillingClient.BillingResponseCode.OK && list.isNotEmpty()) {
                val flowParams = BillingFlowParams.newBuilder()
                    .setProductDetailsParamsList(
                        listOf(
                            BillingFlowParams.ProductDetailsParams.newBuilder()
                                .setProductDetails(list[0])
                                .build()
                        )
                    )
                    .build()
                activity.runOnUiThread {
                    billingClient.launchBillingFlow(activity, flowParams)
                }
            }
        }
    }

    override fun onPurchasesUpdated(result: BillingResult, purchases: MutableList<Purchase>?) {
        if (result.responseCode == BillingClient.BillingResponseCode.OK && purchases != null) {
            for (p in purchases) {
                val consumeParams = ConsumeParams.newBuilder()
                    .setPurchaseToken(p.purchaseToken)
                    .build()
                billingClient.consumeAsync(consumeParams) { res, _ ->
                    if (res.responseCode == BillingClient.BillingResponseCode.OK) {
                        val sku = p.products.firstOrNull() ?: return@consumeAsync
                        activity.runOnUiThread {
                            webView.evaluateJavascript("window.onBillingSuccess && window.onBillingSuccess('$sku');", null)
                        }
                    }
                }
            }
        }
    }
}
