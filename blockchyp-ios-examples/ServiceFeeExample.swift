import BlockChyp

class ExampleClass {

  func example() {
    let client = BlockChyp.init(
      apiKey: "YOUR_API_KEY",
      bearerToken: "YOUR_BEARER_TOKEN",
      signingKey: "YOUR_SIGNING_KEY"
    )

    var request: [String:Any] = [:]
      client.serviceFee(withRequest: request, handler: { (request, response, error) in
        let approved = response["success"] as? Bool
      if (approved.unsafelyUnwrapped) {
        NSLog("Success")
      }
      NSLog("serviceFeeAmount" + ": " + (response["serviceFeeAmount"] as? String).unsafelyUnwrapped)
      NSLog("totalWithServiceFee" + ": " + (response["totalWithServiceFee"] as? String).unsafelyUnwrapped)
    })
  }

