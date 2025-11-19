public class ExternalApiService {
      @future(callout=true)
    public static void callExternalApi(String fileContentBlob) {
        try {
            HttpRequest req = new HttpRequest();
            req.setEndpoint('callout:AWS_Textract');
            req.setMethod('POST'); // Use GET, PUT, or DELETE as required
            req.setHeader('Content-Type', 'application/json');
            req.setHeader('X-Amzn-Trace-Id', 'Root=1-6794a49a-a054f4ed6c5bc62455fe3160;Parent=2a67b69ab9709da0;Sampled=0;Lineage=1:832879fa:0');
            ContentVersion contentVersions = [
                SELECT Id, Title, VersionData 
                FROM ContentVersion 
                WHERE title = 'Member ID Card.pdf' LIMIT 1
            ];
            
               //Blob fileContentBlob = contentVersions.VersionData;
            String base64String = fileContentBlob;
            //   System.debug(EncodingUtil.base64Encode(fileContentBlob));
            // Optionally set bodyamazon
            //req.setBody('{"name": "Sample Lead Form.png"}');
            String jsonPayload = '{"fileBytes": "' + base64String + '"}';
            req.setBody(jsonPayload);
            //Insert the json responce
            
            
            Http http = new Http();
            HttpResponse res = http.send(req);
            
            if (res.getStatusCode() == 200) {
                System.debug('Response: ' + res.getBody());
            } else {
                System.debug('Error: ' + res.getStatus() + ' - ' + res.getBody());
            }
        } catch (Exception e) {
            System.debug('Exception: ' + e.getMessage());
        }
    }
    
}