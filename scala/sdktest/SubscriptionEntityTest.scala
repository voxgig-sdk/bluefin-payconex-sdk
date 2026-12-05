// Generated basic-flow test for the subscription entity (model-driven;
// mirrors the java TestEntity generator). A dependency-free scala-cli test
// object driven by SdkEntityTestMain. Runs against the in-memory test
// transport seeded with the shipped SubscriptionTestData.json fixtures.

import java.util.{ArrayList, LinkedHashMap, List => JList, Map => JMap}

import voxgig.bluefinpayconexsdk.core.{Config, Context, Helpers, SdkEntity, SdkError, BluefinPayconexSDK}
import voxgig.bluefinpayconexsdk.feature.BaseFeature
import voxgig.bluefinpayconexsdk.utility.struct.Struct

object SubscriptionEntityTest {

  import SdkTestSupport.{B, I, jl, om}

  private def hasFeature(name: String): Boolean = {
    val fm = Helpers.toMapAny(Config.sharedConfig().get("feature"))
    fm != null && fm.get(name) != null
  }

  def run(rep: SdkTestReport): Unit = {
    rep.scope("subscription.instance") {
      val testsdk = BluefinPayconexSDK.testSDK()
      val ent = testsdk.subscription(null)
      rep.check("subscription.instance", ent != null, "expected non-null subscription entity")
    }

    rep.scope("subscription.validate") {
      if (hasFeature("validate")) {
        val client = BluefinPayconexSDK.testSDK(null, om("feature" -> om("validate" -> om("active" -> B(true)))))
        val err = try {
          client.subscription(null).load(om("account_id" -> I(1), "id" -> "x"), null)
          null
        } catch { case e: SdkError => e }
        rep.check("subscription.validate", err != null && "validate_failed" == err.code,
          "expected validate_failed, got " + err)
      }
    }

    rep.scope("subscription.basic") {
      val entityData = Helpers.toMapAny(SdkTestSupport.readJson(
          "../.sdk/test/entity/subscription/SubscriptionTestData.json"))
      val options = new LinkedHashMap[String, Object]()
      options.put("entity", entityData.get("existing"))
      val client = BluefinPayconexSDK.testSDK(options, null)

      val idmap = new LinkedHashMap[String, Object]()
      idmap.put("subscription01", "SUBSCRIPTION01")
      idmap.put("subscription02", "SUBSCRIPTION02")
      idmap.put("subscription03", "SUBSCRIPTION03")
      idmap.put("account01", "ACCOUNT01")
      idmap.put("account02", "ACCOUNT02")
      idmap.put("account03", "ACCOUNT03")
      idmap.put("account_id", "ACCOUNT01")
      val now = System.currentTimeMillis()
      val subscriptionRef01DataRaw = Struct.items(Helpers.toMapAny(
          Struct.getpath(entityData, "existing.subscription")))
      val subscriptionRef01Data = Helpers.toMapAny(subscriptionRef01DataRaw.get(0).get(1))

      // UPDATE
      val subscriptionRef01Ent = client.subscription(null)
      val subscriptionRef01DataUp0Up = new LinkedHashMap[String, Object]()
      subscriptionRef01DataUp0Up.put("id", subscriptionRef01Data.get("id"))
      subscriptionRef01DataUp0Up.put("account_id", idmap.get("account_id"))
      val subscriptionRef01MarkdefUp0Name = "createdAt"
      val subscriptionRef01MarkdefUp0Value = "Mark01-subscription_ref01_" + now
      subscriptionRef01DataUp0Up.put(subscriptionRef01MarkdefUp0Name, subscriptionRef01MarkdefUp0Value)
      val subscriptionRef01ResdataUp0Result = subscriptionRef01Ent.update(subscriptionRef01DataUp0Up, null)
      val subscriptionRef01ResdataUp0 = Helpers.toMapAny(subscriptionRef01ResdataUp0Result match { case e: SdkEntity => e.data(); case o => o })
      rep.check("subscription.update.map", subscriptionRef01ResdataUp0 != null, "expected update result to be a map")
      rep.eq("subscription.update.id", subscriptionRef01DataUp0Up.get("id"), subscriptionRef01ResdataUp0.get("id"))
      rep.eq("subscription.update.mark", subscriptionRef01MarkdefUp0Value, subscriptionRef01ResdataUp0.get(subscriptionRef01MarkdefUp0Name))

      // LOAD
      val subscriptionRef01MatchDt0 = new LinkedHashMap[String, Object]()
      subscriptionRef01MatchDt0.put("id", subscriptionRef01Data.get("id"))
      subscriptionRef01MatchDt0.put("account_id", Option(idmap.get("account_id")).getOrElse(idmap.get("account01")))
      val subscriptionRef01DataDt0Loaded = subscriptionRef01Ent.load(subscriptionRef01MatchDt0, null)
      val subscriptionRef01DataDt0LoadResult = Helpers.toMapAny(subscriptionRef01DataDt0Loaded match { case e: SdkEntity => e.data(); case o => o })
      rep.check("subscription.load.map", subscriptionRef01DataDt0LoadResult != null, "expected load result to be a map")
      rep.eq("subscription.load.id", subscriptionRef01Data.get("id"), subscriptionRef01DataDt0LoadResult.get("id"))
    }
  }
}
