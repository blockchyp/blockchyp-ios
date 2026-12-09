import BlockChyp

class ExampleClass {

  func example() {
    let client = BlockChyp.init(
      apiKey: "YOUR_API_KEY",
      bearerToken: "YOUR_BEARER_TOKEN",
      signingKey: "YOUR_SIGNING_KEY"
    )

    var request: [String:Any] = [:]
      client.transientKey(withRequest: request, handler: { (request, response, error) in
        let approved = response["success"] as? Bool
      if (approved.unsafelyUnwrapped) {
        NSLog("Success")
      }
      NSLog("apiKey" + ": " + (response["apiKey"] as? String).unsafelyUnwrapped)
      NSLog("bearerToken" + ": " + (response["bearerToken"] as? String).unsafelyUnwrapped)
      NSLog("signingKey" + ": " + (response["signingKey"] as? String).unsafelyUnwrapped)
    })
  }

