const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { defineSecret } = require("firebase-functions/params");
const stripeKey = defineSecret("STRIPE_SECRET_KEY");

// Prices live on the server, in cents.
const PRICES = { ebook: 900, course: 4900 };

exports.createPaymentIntent = onCall(
  { secrets: [stripeKey] },
  async (request) => {
    if (!request.auth) {
      throw new HttpsError("unauthenticated", "Sign in first.");
    }
    const amount = Object.hasOwn(PRICES, request.data.productId)
      ? PRICES[request.data.productId]
      : null;
    if (!amount) {
      throw new HttpsError("invalid-argument", "Unknown product.");
    }
    const stripe = require("stripe")(stripeKey.value());
    const intent = await stripe.paymentIntents.create({
      amount,
      currency: "usd",
      metadata: { uid: request.auth.uid, productId: request.data.productId },
    });
    return { clientSecret: intent.client_secret };
  }
);
