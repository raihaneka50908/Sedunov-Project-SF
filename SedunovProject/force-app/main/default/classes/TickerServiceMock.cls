@IsTest
public class TickerServiceMock implements HttpCalloutMock {

    public HTTPResponse respond(HTTPRequest req) {

        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');

        if (req.getEndpoint().contains('INVALID')) {
            res.setStatusCode(404);
            res.setBody('{ "status": "NOT_FOUND" }');
        } else {
            res.setStatusCode(200);
            res.setBody(
                '{' +
                '  "results": {' +
                '    "ticker": "IBM",' +
                '    "name": "International Business Machines",' +
                '    "market_cap": 120000000000,' +
                '    "primary_exchange": "NYSE",' +
                '    "market": "stocks",' +
                '    "description": "IBM is a global technology company",' +
                '    "sic_description": "ELECTRONIC COMPUTERS",' +
                '    "list_date": "1980-12-12",' +   // ← KOMA PENTING
                '    "composite_figi": "BBG000B9XRY4"' +
                '  }' +
                '}'
            );
        }

        return res;
    }
}