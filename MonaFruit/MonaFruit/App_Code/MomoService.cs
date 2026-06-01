using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using Newtonsoft.Json.Linq;

namespace MonaFruit.App_Code
{
    public class MomoService
    {
        private static readonly string endpoint = "https://test-payment.momo.vn/v2/gateway/api/create";
        private static readonly string partnerCode = "MOMO5RGX20191128";
        private static readonly string accessKey = "M8br6v77c5CMf3bc";
        private static readonly string secretKey = "nqQiVSgDMy809doWH8edEGEtdbcfYWxP";

        public string CreatePayment(string orderId, string orderInfo, string amount, string returnUrl, string notifyUrl)
        {
            string requestId = Guid.NewGuid().ToString();
            string requestType = "captureWallet";
            string extraData = "";

            // 1. Tạo chuỗi dữ liệu thô (Raw Data) để ký
            string rawHash = "accessKey=" + accessKey +
                             "&amount=" + amount +
                             "&extraData=" + extraData +
                             "&ipnUrl=" + notifyUrl +
                             "&orderId=" + orderId +
                             "&orderInfo=" + orderInfo +
                             "&partnerCode=" + partnerCode +
                             "&redirectUrl=" + returnUrl +
                             "&requestId=" + requestId +
                             "&requestType=" + requestType;

            // 2. Ký tên (Signature) bằng thuật toán HMAC-SHA256
            string signature = ComputeHmacSha256(rawHash, secretKey);

            // 3. Tạo JSON request body
            JObject message = new JObject
        {
            { "partnerCode", partnerCode },
            { "partnerName", "MonaFruit" },
            { "storeId", "MonaStore" },
            { "requestId", requestId },
            { "amount", amount },
            { "orderId", orderId },
            { "orderInfo", orderInfo },
            { "redirectUrl", returnUrl },
            { "ipnUrl", notifyUrl },
            { "lang", "vi" },
            { "extraData", extraData },
            { "requestType", requestType },
            { "signature", signature }
        };

            // 4. Gửi Request sang Momo
            string responseFromMomo = SendPaymentRequest(endpoint, message.ToString());
            JObject jmessage = JObject.Parse(responseFromMomo);

            // 5. Lấy đường dẫn thanh toán (payUrl)
            return jmessage.GetValue("payUrl").ToString();
        }

        // Hàm mã hóa SHA256
        private string ComputeHmacSha256(string message, string secretKey)
        {
            byte[] keyByte = Encoding.UTF8.GetBytes(secretKey);
            byte[] messageBytes = Encoding.UTF8.GetBytes(message);
            using (var hmacsha256 = new HMACSHA256(keyByte))
            {
                byte[] hashmessage = hmacsha256.ComputeHash(messageBytes);
                string hex = BitConverter.ToString(hashmessage);
                return hex.Replace("-", "").ToLower();
            }
        }

        // Hàm gửi POST Request
        private string SendPaymentRequest(string endpoint, string postJsonString)
        {
            try
            {
                HttpWebRequest httpWReq = (HttpWebRequest)WebRequest.Create(endpoint);
                var postData = Encoding.UTF8.GetBytes(postJsonString);

                httpWReq.ProtocolVersion = HttpVersion.Version11;
                httpWReq.Method = "POST";
                httpWReq.ContentType = "application/json";
                httpWReq.ContentLength = postData.Length;

                using (var stream = httpWReq.GetRequestStream())
                {
                    stream.Write(postData, 0, postData.Length);
                }

                var response = (HttpWebResponse)httpWReq.GetResponse();
                string jsonresponse = "";
                using (var reader = new StreamReader(response.GetResponseStream()))
                {
                    jsonresponse = reader.ReadToEnd();
                }
                return jsonresponse;
            }
            catch (WebException e)
            {
                return e.Message;
            }
        }
    }
}