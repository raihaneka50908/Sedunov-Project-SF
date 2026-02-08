@IsTest
public class TickerServiceInvocableTest {

    @IsTest
    static void testTickerFound() {

        // Register HTTP mock
        Test.setMock(HttpCalloutMock.class, new TickerServiceMock());

        // Prepare request
        TickerServiceInvocable.TickerRequest req =
            new TickerServiceInvocable.TickerRequest();
        req.ticker = 'IBM';

        List<TickerServiceInvocable.TickerRequest> requests =
            new List<TickerServiceInvocable.TickerRequest>{ req };

        // Execute
        Test.startTest();
        List<TickerServiceInvocable.TickerResponse> responses =
            TickerServiceInvocable.getTickerInfoFromFlow(requests);
        Test.stopTest();

        // Assert
        System.assertEquals(1, responses.size());

        TickerServiceInvocable.TickerResponse r = responses[0];

        System.assertEquals('Found', r.Status);
        System.assertEquals('IBM', r.ticker);
        System.assertEquals(
            'International Business Machines',
            r.companyName
        );
        System.assertEquals(
            'ELECTRONIC COMPUTERS',
            r.Sector
        );
        System.assertEquals(
            Date.newInstance(1980, 12, 12),
            r.listdate
        );
        System.assertNotEquals(null, r.marketCap);
    }

    @IsTest
    static void testTickerNotFound() {

        // Register HTTP mock
        Test.setMock(HttpCalloutMock.class, new TickerServiceMock());

        // Prepare request
        TickerServiceInvocable.TickerRequest req =
            new TickerServiceInvocable.TickerRequest();
        req.ticker = 'INVALID';

        List<TickerServiceInvocable.TickerRequest> requests =
            new List<TickerServiceInvocable.TickerRequest>{ req };

        // Execute
        Test.startTest();
        List<TickerServiceInvocable.TickerResponse> responses =
            TickerServiceInvocable.getTickerInfoFromFlow(requests);
        Test.stopTest();

        // Assert
        System.assertEquals(1, responses.size());

        TickerServiceInvocable.TickerResponse r = responses[0];

        System.assertEquals('Not Found', r.Status);
        System.assertEquals('INVALID', r.ticker);
    }
}