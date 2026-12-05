// Generated basic-flow test for the transaction_meta entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped TransactionMetaTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object TransactionMetaEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("transaction_meta.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.transactionMeta(null)
      rep.check("transaction_meta.instance", ent != null, "expected non-null transaction_meta entity")
    }

    rep.scope("transaction_meta.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.transactionMeta(null).create(om("account_id" -> I(1)), null)
          null
        } catch { case e: SdkError => e }
        rep.check("transaction_meta.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("transaction_meta.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/transaction_meta/TransactionMetaTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("transaction_meta01", "TRANSACTION_META01")
      idmap.put("transaction_meta02", "TRANSACTION_META02")
      idmap.put("transaction_meta03", "TRANSACTION_META03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      val now = System.currentTimeMillis()

      // CREATE
      val transactionMetaRef01Ent = client.transactionMeta(null)
      var transactionMetaRef01Data = Helpers.toMapAny(Struct.getprop(
          Struct.getpath(entityData, "new.transaction_meta"), "transaction_meta_ref01"))
      transactionMetaRef01Data.put("account_id", idmap.get("account01"))
      val transactionMetaRef01DataResult = transactionMetaRef01Ent.create(transactionMetaRef01Data, null)
      transactionMetaRef01Data = Helpers.toMapAny(transactionMetaRef01DataResult match { case e: SdkEntity => e.data(); case o => o })
      rep.check("transaction_meta.create.map", transactionMetaRef01Data != null, "expected create result to be a map")
    }
  }
}
