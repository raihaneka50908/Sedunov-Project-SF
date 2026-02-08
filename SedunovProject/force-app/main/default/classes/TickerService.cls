public class TickerService {

    public static TickerResult getTickerInfo(String ticker) {
        // API Key (contoh – sebaiknya pakai Named Credential di prod)
        String apikey = System.Label.ApiKey_Polygon_IO;

        // Build endpoint
        String endpoint =
            'https://api.massive.com/v3/reference/tickers/' +
            ticker +
            '?apiKey=' + apiKey;

        // HTTP Callout
        HttpRequest req = new HttpRequest();
        req.setEndpoint(endpoint);
        req.setMethod('GET');

        Http http = new Http();
        HttpResponse res = http.send(req);

        // Handle response
        if (res.getStatusCode() == 200) {
            Map<String, Object> body =
                (Map<String, Object>) JSON.deserializeUntyped(res.getBody());

            Map<String, Object> results =
                (Map<String, Object>) body.get('results');

            TickerResult result = new TickerResult();
            result.companyName = (String) results.get('name');
            result.marketCap = (Decimal) results.get('market_cap');
            result.ticker = (String) results.get('ticker');

            return result;
        }

        return null;
    }

    // Wrapper class (biar rapi)
    public class TickerResult {
        public String ticker;
        public String companyName;
        public Decimal marketCap;
    }
}