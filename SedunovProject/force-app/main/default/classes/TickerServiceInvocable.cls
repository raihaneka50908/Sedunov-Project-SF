public class TickerServiceInvocable {

    // ===== INPUT FROM FLOW =====
    public class TickerRequest {
        @InvocableVariable(required=true)
        public String ticker;
    }

    // ===== OUTPUT TO FLOW =====
    public class TickerResponse {
        @InvocableVariable public String ticker;
        @InvocableVariable public String companyName;
        @InvocableVariable public Decimal marketCap;
        @InvocableVariable public String market;
        @InvocableVariable public String Tipe;
        @InvocableVariable public String Description;
        @InvocableVariable public String Status;
        @InvocableVariable public String Sector;
        @InvocableVariable public Date listdate;
        @InvocableVariable public String Composite_FIGI;
        
        @InvocableVariable public String iconUrl;
    	@InvocableVariable public String logoUrl;
    }

    // ===== INVOCABLE METHOD =====
    @InvocableMethod(
        label='Get Ticker Info'
        description='Get company name and market cap by ticker symbol'
    )
    public static List<TickerResponse> getTickerInfoFromFlow(
        List<TickerRequest> requests
    ) {
        List<TickerResponse> responses = new List<TickerResponse>();

        String ticker = requests[0].ticker;
        String apiKey = System.Label.apiKey_Polygon_IO;

        TickerResponse r = new TickerResponse();
        r.ticker = ticker;

        try {
            String endpoint =
                'https://api.massive.com/v3/reference/tickers/' +
                ticker +
                '?apiKey=' + apiKey;

            HttpRequest req = new HttpRequest();
            req.setEndpoint(endpoint);
            req.setMethod('GET');
            req.setTimeout(10000); // 10 detik aman

            Http http = new Http();
            HttpResponse res = http.send(req);

            if (res.getStatusCode() == 200) {

                Map<String, Object> body =
                    (Map<String, Object>) JSON.deserializeUntyped(res.getBody());

                Map<String, Object> results =
                    (Map<String, Object>) body.get('results');
                

                if (results != null) {
                    r.companyName = (String) results.get('name');
                    r.marketCap = (Decimal) results.get('market_cap');
                    r.market = (String) results.get('primary_exchange');
                    r.Tipe = (String) results.get('market');
                    r.Description = (String) results.get('description');
                    r.Sector = (String) results.get('sic_description');
                    r.listdate = Date.valueOf((String) results.get('list_date'));
                    r.Composite_FIGI = (String) results.get('composite_figi');
                    r.Status = 'Found';
                    if (results.containsKey('branding') && results.get('branding') != null) {
                        Map<String, Object> branding =
                            (Map<String, Object>) results.get('branding');
                
                        r.iconUrl = (String) branding.get('icon_url');
                        r.logoUrl = (String) branding.get('logo_url');
    			}
                } else {
                    r.Status = 'Not Found';
                    r.Description = 'No results returned from API';
                }

            } else {
                r.Status = 'Not Found';
                r.Description =
                    'Not Found';
            }

        } catch (Exception e) {
            r.Status = 'Error';
            r.Description = e.getMessage();
        }

        responses.add(r);
        return responses;
    }
}