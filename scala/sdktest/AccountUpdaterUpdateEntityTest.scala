// Generated basic-flow test for the account_updater_update entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped AccountUpdaterUpdateTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object AccountUpdaterUpdateEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("account_updater_update.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.accountUpdaterUpdate(null)
      rep.check("account_updater_update.instance", ent != null, "expected non-null account_updater_update entity")
    }

    rep.scope("account_updater_update.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.accountUpdaterUpdate(null).list(om("account_id" -> I(1), "update_id" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("account_updater_update.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("account_updater_update.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/account_updater_update/AccountUpdaterUpdateTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("account_updater_update01", "ACCOUNT_UPDATER_UPDATE01")
      idmap.put("account_updater_update02", "ACCOUNT_UPDATER_UPDATE02")
      idmap.put("account_updater_update03", "ACCOUNT_UPDATER_UPDATE03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      idmap.put("update01", "UPDATE01")
      val now = System.currentTimeMillis()

      // LIST
      val accountUpdaterUpdateRef01Ent = client.accountUpdaterUpdate(null)
      val accountUpdaterUpdateRef01Match = new LinkedHashMap[String, Object]()
      accountUpdaterUpdateRef01Match.put("account_id", idmap.get("account01"))
      accountUpdaterUpdateRef01Match.put("update_id", idmap.get("update01"))
      val accountUpdaterUpdateRef01ListResult = accountUpdaterUpdateRef01Ent.list(accountUpdaterUpdateRef01Match, null)
      rep.check("account_updater_update.list.islist", accountUpdaterUpdateRef01ListResult.isInstanceOf[JList[?]], "expected list result to be an array, got " + accountUpdaterUpdateRef01ListResult)
    }
  }
}
