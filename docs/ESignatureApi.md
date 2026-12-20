# formkiq_client.ESignatureApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**add_docusign_envelope_reminders**](ESignatureApi.md#add_docusign_envelope_reminders) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/reminders | Request DocuSign signing reminders
[**add_docusign_envelopes**](ESignatureApi.md#add_docusign_envelopes) | **POST** /esignature/docusign/{documentId}/envelopes | Create Docusign Envelope request
[**add_docusign_recipient_view**](ESignatureApi.md#add_docusign_recipient_view) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/views/recipient | Create Docusign Recipient View request
[**add_docusign_sender_view**](ESignatureApi.md#add_docusign_sender_view) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/views/sender | Create Docusign Sender View request
[**add_esignature_docusign_events**](ESignatureApi.md#add_esignature_docusign_events) | **POST** /esignature/docusign/events | Add E-signature event
[**get_docusign_envelope**](ESignatureApi.md#get_docusign_envelope) | **GET** /esignature/docusign/{documentId}/envelopes/{envelopeId} | Get Docusign envelope and recipient status
[**get_docusign_envelope_audit_events**](ESignatureApi.md#get_docusign_envelope_audit_events) | **GET** /esignature/docusign/{documentId}/envelopes/{envelopeId}/auditEvents | Get DocuSign envelope audit events
[**void_docusign_envelope**](ESignatureApi.md#void_docusign_envelope) | **POST** /esignature/docusign/{documentId}/envelopes/{envelopeId}/void | Void a DocuSign envelope


# **add_docusign_envelope_reminders**
> AddDocusignEnvelopeRemindersResponse add_docusign_envelope_reminders(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment, add_docusign_envelope_reminders_request=add_docusign_envelope_reminders_request)

Request DocuSign signing reminders

Resends signing notifications for an in-progress DocuSign envelope; available as an Add-On Module. With no request body, an empty object, or an omitted or null recipientIds property, DocuSign reminds all eligible recipients at the current routing step. Unknown properties, including singular recipientId, name, and email, are ignored. For example, {"recipientId":"1"} requests an envelope-wide reminder, not a reminder for signer "1". Supply a nonempty recipientIds array to remind only the selected eligible signers. Strings are the recommended ID format; numeric and boolean array entries are converted to strings before validation. Obtain IDs from recipients.signers[].recipientId in GET /esignature/docusign/{documentId}/envelopes/{envelopeId}. Every selected signer must still be awaiting action at the current routing step when this request is processed. Validate the entire selection before issuing a resend. Completed and future-step signers cannot be targeted. Invalid non-null recipientIds selections never fall back to reminding all recipients. Recipient notification settings are respected; this operation does not send FormKiQ notifications to embedded-only or email-suppressed signers. Requires write access to the selected document or artifact and a matching stored envelope ID. The operation resends the existing invitation without changing recipients, documents, routing, or automatic reminder settings. Targeted responses report each selected recipient's acceptance or failure, with no overall status. Acceptance does not confirm notification delivery. Do not automatically retry after a timeout because the reminder may already have been requested. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example


```python
import formkiq_client
from formkiq_client.models.add_docusign_envelope_reminders_request import AddDocusignEnvelopeRemindersRequest
from formkiq_client.models.add_docusign_envelope_reminders_response import AddDocusignEnvelopeRemindersResponse
from formkiq_client.models.docusign_environment import DocusignEnvironment
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)
    environment = formkiq_client.DocusignEnvironment() # DocusignEnvironment | DocuSign environment. When omitted, defaults to the matching account's configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional)
    add_docusign_envelope_reminders_request = {} # AddDocusignEnvelopeRemindersRequest |  (optional)

    try:
        # Request DocuSign signing reminders
        api_response = api_instance.add_docusign_envelope_reminders(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment, add_docusign_envelope_reminders_request=add_docusign_envelope_reminders_request)
        print("The response of ESignatureApi->add_docusign_envelope_reminders:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->add_docusign_envelope_reminders: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]
 **environment** | [**DocusignEnvironment**](.md)| DocuSign environment. When omitted, defaults to the matching account&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | [optional]
 **add_docusign_envelope_reminders_request** | [**AddDocusignEnvelopeRemindersRequest**](AddDocusignEnvelopeRemindersRequest.md)|  | [optional] 

### Return type

[**AddDocusignEnvelopeRemindersResponse**](AddDocusignEnvelopeRemindersResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | Reminder request processed. For targeted requests, inspect each entry in recipients for acceptance or failure; HTTP 200 does not mean all selected recipients succeeded. An envelope-wide request returns an empty object when DocuSign accepts it, because individual recipient outcomes are not returned. Acceptance does not confirm delivery. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid parameters, missing DocuSign configuration, ineligible envelope state, or unknown or ineligible signers. Non-null, non-array recipientIds selections, empty arrays, duplicate IDs after string conversion, and null, blank, object, or array entries are rejected. Numeric and boolean entries are converted to strings before validation. An omitted or null recipientIds property requests an envelope-wide reminder; unknown properties such as singular recipientId are ignored. Draft and terminal envelopes cannot be reminded. Blank, unconfigured, or inaccessible accountId selections are rejected without falling back to another account. |  -  |
**401** | Authentication required |  -  |
**403** | Write access to the selected document or artifact is denied |  -  |
**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
**429** | DocuSign rate limit exceeded |  -  |
**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
**504** | DocuSign request timed out; reminder delivery outcome is unknown |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **add_docusign_envelopes**
> AddDocusignEnvelopesResponse add_docusign_envelopes(document_id, add_docusign_envelopes_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)

Create Docusign Envelope request

Create a DocuSign envelope for the selected document or artifact; available as an Add-On Module. Recipient tabs support signatures, initials, automatic signing dates, recipient-entered dates, and single-line or multiline text. See DocusignSigningTabs for the supported collections and validation rules. An explicit accountId query parameter selects the matching site configuration and provider account for this request. When omitted, uses the existing default docusign configuration and the first account returned for that identity. The selected account's settings control automatic Date Signed formatting. Supply accountId separately on each supported request that needs the same override. For example, POST /esignature/docusign/{documentId}/envelopes?siteId=contracts&accountId=a1111111-b222-4333-8444-e55555555555 selects that configured account.

### Example


```python
import formkiq_client
from formkiq_client.models.add_docusign_envelopes_request import AddDocusignEnvelopesRequest
from formkiq_client.models.add_docusign_envelopes_response import AddDocusignEnvelopesResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    add_docusign_envelopes_request = {"emailSubject":"Please review and sign","environment":"DEVELOPMENT","status":"sent","signers":[{"name":"Jane Smith","email":"signer1@example.com","recipientId":"1","routingOrder":"1","tabs":{"signHereTabs":[{"anchorString":"signature1"}],"dateSignedTabs":[{"anchorString":"date1","tabLabel":"signedOn","anchorIgnoreIfNotPresent":"false"}],"textTabs":[{"anchorString":"text1","tabLabel":"comments","anchorIgnoreIfNotPresent":"false","width":"300","height":"80","maxLength":"1000","required":"true"}]}}]} # AddDocusignEnvelopesRequest | 
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)

    try:
        # Create Docusign Envelope request
        api_response = api_instance.add_docusign_envelopes(document_id, add_docusign_envelopes_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)
        print("The response of ESignatureApi->add_docusign_envelopes:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->add_docusign_envelopes: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **add_docusign_envelopes_request** | [**AddDocusignEnvelopesRequest**](AddDocusignEnvelopesRequest.md)|  | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]

### Return type

[**AddDocusignEnvelopesResponse**](AddDocusignEnvelopesResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid envelope request or blank, unconfigured, or inaccessible accountId. |  -  |
**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **add_docusign_recipient_view**
> AddDocusignRecipientViewResponse add_docusign_recipient_view(document_id, envelope_id, add_docusign_recipient_view_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)

Create Docusign Recipient View request

Creates a DocuSign recipient view for the selected document or artifact; available as an Add-On Module. An explicit accountId selects the matching site configuration and provider account for this request. When omitted, retains the default docusign configuration and first-account behavior. Supply the account that owns the envelope; DocuSign validates envelope access within that account. The returned view URL is not modified to switch accounts.

### Example


```python
import formkiq_client
from formkiq_client.models.add_docusign_recipient_view_request import AddDocusignRecipientViewRequest
from formkiq_client.models.add_docusign_recipient_view_response import AddDocusignRecipientViewResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    add_docusign_recipient_view_request = formkiq_client.AddDocusignRecipientViewRequest() # AddDocusignRecipientViewRequest | 
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)

    try:
        # Create Docusign Recipient View request
        api_response = api_instance.add_docusign_recipient_view(document_id, envelope_id, add_docusign_recipient_view_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)
        print("The response of ESignatureApi->add_docusign_recipient_view:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->add_docusign_recipient_view: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **add_docusign_recipient_view_request** | [**AddDocusignRecipientViewRequest**](AddDocusignRecipientViewRequest.md)|  | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]

### Return type

[**AddDocusignRecipientViewResponse**](AddDocusignRecipientViewResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid view request, blank, unconfigured, or inaccessible accountId, missing configuration, or a provider rejection of envelope access. |  -  |
**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **add_docusign_sender_view**
> AddDocusignSenderViewResponse add_docusign_sender_view(document_id, envelope_id, add_docusign_sender_view_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)

Create Docusign Sender View request

Creates a DocuSign sender view for the selected document or artifact; available as an Add-On Module. An explicit accountId selects the matching site configuration and provider account for this request. When omitted, retains the default docusign configuration and first-account behavior. Supply the account that owns the envelope; DocuSign validates envelope access within that account. The returned view URL is not modified to switch accounts.

### Example


```python
import formkiq_client
from formkiq_client.models.add_docusign_sender_view_request import AddDocusignSenderViewRequest
from formkiq_client.models.add_docusign_sender_view_response import AddDocusignSenderViewResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    add_docusign_sender_view_request = {"returnUrl":"https://console.example.com/agreements/123/esignature"} # AddDocusignSenderViewRequest | 
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)

    try:
        # Create Docusign Sender View request
        api_response = api_instance.add_docusign_sender_view(document_id, envelope_id, add_docusign_sender_view_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id)
        print("The response of ESignatureApi->add_docusign_sender_view:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->add_docusign_sender_view: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **add_docusign_sender_view_request** | [**AddDocusignSenderViewRequest**](AddDocusignSenderViewRequest.md)|  | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]

### Return type

[**AddDocusignSenderViewResponse**](AddDocusignSenderViewResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid view request, blank, unconfigured, or inaccessible accountId, missing configuration, or a provider rejection of envelope access. |  -  |
**403** | Access to the selected document, artifact, or configured DocuSign account is denied |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **add_esignature_docusign_events**
> AddResponse add_esignature_docusign_events()

Add E-signature event

DocuSign callback URL handler; available as an Add-On Module. Uses the site's existing docusign configuration and HMAC verification behavior.

### Example


```python
import formkiq_client
from formkiq_client.models.add_response import AddResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)


# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)

    try:
        # Add E-signature event
        api_response = api_instance.add_esignature_docusign_events()
        print("The response of ESignatureApi->add_esignature_docusign_events:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->add_esignature_docusign_events: %s\n" % e)
```



### Parameters

This endpoint does not need any parameter.

### Return type

[**AddResponse**](AddResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | 200 OK |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_docusign_envelope**
> GetDocusignEnvelopeResponse get_docusign_envelope(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)

Get Docusign envelope and recipient status

Retrieves the DocuSign envelope using include=recipients and returns the DocuSign response directly, including envelope status and recipient routing information. No FormKiQ fields or wrapper are added. The envelope must be associated with the selected document or artifact. This read-only operation does not update document attributes or download the signed document. Available as an Add-On Module. Repeated status polling must be at least 15 minutes apart. Use recipients.signers[].recipientId from this response as entries in the optional recipientIds array in POST /esignature/docusign/{documentId}/envelopes/{envelopeId}/reminders to request reminders for selected signers. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example


```python
import formkiq_client
from formkiq_client.models.docusign_environment import DocusignEnvironment
from formkiq_client.models.get_docusign_envelope_response import GetDocusignEnvelopeResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)
    environment = formkiq_client.DocusignEnvironment() # DocusignEnvironment | DocuSign environment. When omitted, defaults to the matching account's configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional)

    try:
        # Get Docusign envelope and recipient status
        api_response = api_instance.get_docusign_envelope(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)
        print("The response of ESignatureApi->get_docusign_envelope:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->get_docusign_envelope: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]
 **environment** | [**DocusignEnvironment**](.md)| DocuSign environment. When omitted, defaults to the matching account&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | [optional]

### Return type

[**GetDocusignEnvelopeResponse**](GetDocusignEnvelopeResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | DocuSign envelope with recipients |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid parameters, missing DocuSign configuration, or blank, unconfigured, or inaccessible accountId. |  -  |
**401** | Authentication required |  -  |
**403** | Access to the selected document or artifact is denied |  -  |
**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
**429** | Envelope polling or DocuSign rate limit exceeded |  * Retry-After - Seconds to wait before another lookup <br>  |
**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
**504** | DocuSign request timed out |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_docusign_envelope_audit_events**
> GetDocusignEnvelopeAuditEventsResponse get_docusign_envelope_audit_events(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)

Get DocuSign envelope audit events

Retrieves the audit history recorded by DocuSign for an associated envelope; available as an Add-On Module. Requires read access to the selected document or artifact and validates its stored envelope association before contacting DocuSign. Calls GET /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}/audit_events, resolving the account, API base URI, and OAuth token through the site's selected DocuSign configuration. Returns DocuSign's JSON unchanged, including auditEvents, paymentEvents, and any additional fields, without a FormKiQ wrapper. Includes reminder and resend events when recorded by DocuSign; this history does not guarantee that every reminder is recorded or confirm inbox delivery. Reminder and resend webhook subscriptions are separate from this operation. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example


```python
import formkiq_client
from formkiq_client.models.docusign_environment import DocusignEnvironment
from formkiq_client.models.get_docusign_envelope_audit_events_response import GetDocusignEnvelopeAuditEventsResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)
    environment = formkiq_client.DocusignEnvironment() # DocusignEnvironment | DocuSign environment. When omitted, defaults to the matching account's configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional)

    try:
        # Get DocuSign envelope audit events
        api_response = api_instance.get_docusign_envelope_audit_events(document_id, envelope_id, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)
        print("The response of ESignatureApi->get_docusign_envelope_audit_events:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->get_docusign_envelope_audit_events: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]
 **environment** | [**DocusignEnvironment**](.md)| DocuSign environment. When omitted, defaults to the matching account&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | [optional]

### Return type

[**GetDocusignEnvelopeAuditEventsResponse**](GetDocusignEnvelopeAuditEventsResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | DocuSign envelope audit history returned unchanged |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Prevents caching of the envelope audit history <br>  |
**400** | Invalid parameters, missing DocuSign configuration, or blank, unconfigured, or inaccessible accountId. |  -  |
**401** | Authentication required |  -  |
**403** | Read access to the selected document or artifact is denied |  -  |
**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
**429** | DocuSign rate limit exceeded |  * Retry-After - Seconds to wait before another lookup <br>  |
**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
**504** | DocuSign request timed out |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **void_docusign_envelope**
> VoidDocusignEnvelopeResponse void_docusign_envelope(document_id, envelope_id, void_docusign_envelope_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)

Void a DocuSign envelope

Cancels an in-progress DocuSign envelope; available as an Add-On Module. Requires write access to the selected document or artifact and a matching stored envelope ID. Calls DocuSign's envelope update API, PUT /restapi/v2.1/accounts/{accountId}/envelopes/{envelopeId}, with status set to voided and the supplied voidedReason. DocuSign notifies recipients that the envelope was voided, including the supplied reason. Only sent or delivered envelopes can be voided. If the envelope is already voided, returns its current state without another update or changing its original reason. Voiding cannot be undone. The existing envelope-voided callback updates the stored FormKiQ status. After a timeout, the outcome is unknown; check the existing GET envelope status endpoint before attempting the operation again. An explicit accountId selects the matching docusign or additionalDocusignAccounts configuration, its credentials, and the provider account for this request only. When omitted, uses the existing default docusign configuration and the first account returned for that identity. Use the account that owns the envelope; DocuSign validates envelope access within the selected account.

### Example


```python
import formkiq_client
from formkiq_client.models.docusign_environment import DocusignEnvironment
from formkiq_client.models.void_docusign_envelope_request import VoidDocusignEnvelopeRequest
from formkiq_client.models.void_docusign_envelope_response import VoidDocusignEnvelopeResponse
from formkiq_client.rest import ApiException
from pprint import pprint

# Defining the host is optional and defaults to http://localhost
# See configuration.py for a list of all supported configuration parameters.
configuration = formkiq_client.Configuration(
    host = "http://localhost"
)

# The client must configure the authentication and authorization parameters
# in accordance with the API server security policy.
# Examples for each auth method are provided below, use the example that
# satisfies your auth use case.

# Enter a context with an instance of the API client
with formkiq_client.ApiClient(configuration) as api_client:
    # Create an instance of the API class
    api_instance = formkiq_client.ESignatureApi(api_client)
    document_id = 'document_id_example' # str | Document Identifier
    envelope_id = 'envelope_id_example' # str | Docusign Envelope Id
    void_docusign_envelope_request = {"voidedReason":"Document has been replaced."} # VoidDocusignEnvelopeRequest | 
    site_id = 'site_id_example' # str | Site Identifier (optional)
    artifact_id = 'artifact_id_example' # str | Artifact Document Identifier (optional)
    account_id = 'a1111111-b222-4333-8444-e55555555555' # str | Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. (optional)
    environment = formkiq_client.DocusignEnvironment() # DocusignEnvironment | DocuSign environment. When omitted, defaults to the matching account's configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. (optional)

    try:
        # Void a DocuSign envelope
        api_response = api_instance.void_docusign_envelope(document_id, envelope_id, void_docusign_envelope_request, site_id=site_id, artifact_id=artifact_id, account_id=account_id, environment=environment)
        print("The response of ESignatureApi->void_docusign_envelope:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ESignatureApi->void_docusign_envelope: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **document_id** | **str**| Document Identifier | 
 **envelope_id** | **str**| Docusign Envelope Id | 
 **void_docusign_envelope_request** | [**VoidDocusignEnvelopeRequest**](VoidDocusignEnvelopeRequest.md)|  | 
 **site_id** | **str**| Site Identifier | [optional] 
 **artifact_id** | **str**| Artifact Document Identifier | [optional] 
 **account_id** | **str**| Optional DocuSign account override for this request. When supplied, selects the matching docusign or additionalDocusignAccounts configuration, authenticates with its credentials, and uses the exact provider account and matching API base URI returned by DocuSign. When omitted, retains existing behavior: use the default docusign configuration and the first account returned for its identity. A configured docusign.accountId does not implicitly set this parameter. Supply accountId separately on each supported request that needs an override. Blank, unconfigured, or inaccessible selections fail without falling back to another account. | [optional]
 **environment** | [**DocusignEnvironment**](.md)| DocuSign environment. When omitted, defaults to the matching account&#39;s configuration when accountId is supplied, otherwise to the default docusign configuration. Required when the selected configuration has no default environment. Use the environment in which the envelope was created. | [optional]

### Return type

[**VoidDocusignEnvelopeResponse**](VoidDocusignEnvelopeResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | DocuSign envelope voided successfully |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid parameters, missing, blank, or overlong voidedReason, missing DocuSign configuration, blank, unconfigured, or inaccessible accountId, or an envelope that is not eligible to be voided. |  -  |
**401** | Authentication required |  -  |
**403** | Write access to the selected document or artifact is denied |  -  |
**404** | Document, artifact, or associated DocuSign envelope not found |  -  |
**429** | DocuSign rate limit exceeded |  -  |
**502** | DocuSign authentication failure, upstream error, or invalid response |  -  |
**504** | DocuSign request timed out; the void operation outcome is unknown |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

