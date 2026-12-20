# formkiq_client.ShortlinksApi

All URIs are relative to *http://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**add_shortlink**](ShortlinksApi.md#add_shortlink) | **POST** /shortlinks | Add shortlink
[**delete_shortlink**](ShortlinksApi.md#delete_shortlink) | **DELETE** /shortlinks/{slug} | Delete a short link
[**get_shortlinks**](ShortlinksApi.md#get_shortlinks) | **GET** /shortlinks | Get shortlinks
[**update_shortlink**](ShortlinksApi.md#update_shortlink) | **PATCH** /shortlinks/{slug} | Update a short link target


# **add_shortlink**
> AddShortlinkResponse add_shortlink(add_shortlink_request, site_id=site_id)

Add shortlink

Create a short link for exactly one target, either `targetUrl` or `document`.
URL targets redirect anonymously from `/s/{slug}` to the stored URL.
Document targets redirect from `/s/{slug}` to the Shortlinks API's
`/s/documents/{slug}/url` endpoint, where the caller must supply a valid JWT.
Creating a document link also requires read access to the specified document.
The optional siteId query parameter selects the site for the short link and its document.
Set document.versionKey to pin a document link to an exact version. Omit it or set
it to null to resolve the latest version each time the link is used.
The short-link record has an independent lifecycle: changes to or deletion of
document metadata do not update or revoke the short link. Content delivery still
depends on the target content or version remaining available.

### Example


```python
import formkiq_client
from formkiq_client.models.add_shortlink_request import AddShortlinkRequest
from formkiq_client.models.add_shortlink_response import AddShortlinkResponse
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
    api_instance = formkiq_client.ShortlinksApi(api_client)
    add_shortlink_request = formkiq_client.AddShortlinkRequest() # AddShortlinkRequest | 
    site_id = 'site_id_example' # str | Site Identifier (optional)

    try:
        # Add shortlink
        api_response = api_instance.add_shortlink(add_shortlink_request, site_id=site_id)
        print("The response of ShortlinksApi->add_shortlink:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ShortlinksApi->add_shortlink: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **add_shortlink_request** | [**AddShortlinkRequest**](AddShortlinkRequest.md)|  | 
 **site_id** | **str**| Site Identifier | [optional]

### Return type

[**AddShortlinkResponse**](AddShortlinkResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**201** | 201 CREATED |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**400** | Invalid request. Supply exactly one of targetUrl or document. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **delete_shortlink**
> delete_shortlink(slug, site_id=site_id)

Delete a short link

Delete a short link by slug, including URL and document targets. Requires the Shortlinks Add-On Module and `DELETE_SHORTLINKS` on the link's site.

### Example


```python
import formkiq_client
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
    api_instance = formkiq_client.ShortlinksApi(api_client)
    slug = 'slug_example' # str | Slug of the URL or document short link to delete.
    site_id = 'site_id_example' # str | Site Identifier (optional)

    try:
        # Delete a short link
        api_instance.delete_shortlink(slug, site_id=site_id)
    except Exception as e:
        print("Exception when calling ShortlinksApi->delete_shortlink: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **str**| Slug of the URL or document short link to delete. |
 **site_id** | **str**| Site Identifier | [optional]

### Return type

void (empty response body)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**204** | The short-link record was deleted. Further resolution returns 404. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  |
**403** | The caller lacks permission to delete short links for the specified site. |  -  |
**404** | The short link was not found for the specified site. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **get_shortlinks**
> GetShortlinksResponse get_shortlinks(site_id=site_id, limit=limit, next=next)

Get shortlinks

Return a page of short-link metadata for the selected site.
Requires the Shortlinks Add-On Module and READ_SYSTEM_MANAGEMENT on that site.
The optional siteId query parameter selects the site; limit and next control pagination.
The limit defaults to 10 when omitted, nonnumeric, outside the supported integer range,
or less than 1. Unrecognized or expired public next tokens are ignored,
returning the first page of results.
Listing short links does not resolve their targets or consume any uses.
Stored targetUrl values are returned unchanged, including already signed URLs;
listing does not generate a new target URL. Internal download details, database
keys, and separate authorization bookkeeping fields are not returned.

### Example


```python
import formkiq_client
from formkiq_client.models.get_shortlinks_response import GetShortlinksResponse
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
    api_instance = formkiq_client.ShortlinksApi(api_client)
    site_id = 'site_id_example' # str | Site Identifier (optional)
    limit = '10' # str | Limit Results (optional) (default to '10')
    next = 'next_example' # str | Next page of results token (optional)

    try:
        # Get shortlinks
        api_response = api_instance.get_shortlinks(site_id=site_id, limit=limit, next=next)
        print("The response of ShortlinksApi->get_shortlinks:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ShortlinksApi->get_shortlinks: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **site_id** | **str**| Site Identifier | [optional]
 **limit** | **str**| Limit Results | [optional] [default to &#39;10&#39;]
 **next** | **str**| Next page of results token | [optional]

### Return type

[**GetShortlinksResponse**](GetShortlinksResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | A page of short links for the selected site. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
**401** | Authentication is required. |  -  |
**403** | The caller lacks READ_SYSTEM_MANAGEMENT on the selected site. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **update_shortlink**
> AddShortlinkResponse update_shortlink(slug, update_shortlink_request, site_id=site_id)

Update a short link target

Change the target of an existing short link without changing its slug or URL.
Requires the Shortlinks Add-On Module and WRITE_SHORTLINKS on the link's site.
Updating a document target also requires read access to the resulting document,
artifact, and version on that site.

Supply exactly one of targetUrl or document. Supplying targetUrl replaces any
document target and resolves anonymously. Supplying document updates an existing
document target or replaces a URL target; document targets require a valid JWT
at /s/documents/{slug}/url, as with POST /shortlinks.

Supplying document replaces the whole document target. Always include documentId,
even when it is unchanged. Include artifactId to select an artifact; omit it or set
it to null to select the parent document. Include versionKey to pin an exact version;
omit it or set it to null to follow the latest version. Omitted fields do not retain
values from the previous document target.

The owning site, expiry, usage limit, and redemption count are unchanged.
Updating the target does not renew the link or restore exhausted uses.
Short links and documents have independent lifecycles. This operation changes
only the short-link target; it does not modify the source document. Document
metadata changes or deletion do not update or revoke the short-link record.
Content delivery still depends on the target content or version being available.

### Example


```python
import formkiq_client
from formkiq_client.models.add_shortlink_response import AddShortlinkResponse
from formkiq_client.models.update_shortlink_request import UpdateShortlinkRequest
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
    api_instance = formkiq_client.ShortlinksApi(api_client)
    slug = 'slug_example' # str | Slug of the short link to update.
    update_shortlink_request = {"targetUrl":"https://example.com/updated"} # UpdateShortlinkRequest |
    site_id = 'site_id_example' # str | Site Identifier (optional)

    try:
        # Update a short link target
        api_response = api_instance.update_shortlink(slug, update_shortlink_request, site_id=site_id)
        print("The response of ShortlinksApi->update_shortlink:\n")
        pprint(api_response)
    except Exception as e:
        print("Exception when calling ShortlinksApi->update_shortlink: %s\n" % e)
```



### Parameters


Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **slug** | **str**| Slug of the short link to update. |
 **update_shortlink_request** | [**UpdateShortlinkRequest**](UpdateShortlinkRequest.md)|  |
 **site_id** | **str**| Site Identifier | [optional]

### Return type

[**AddShortlinkResponse**](AddShortlinkResponse.md)

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

### HTTP response details

| Status code | Description | Response headers |
|-------------|-------------|------------------|
**200** | The target was updated. The response contains the unchanged short URL and its resulting access mode. |  * Access-Control-Allow-Origin -  <br>  * Access-Control-Allow-Methods -  <br>  * Access-Control-Allow-Headers -  <br>  * Cache-Control - Target update responses use no-store. <br>  |
**400** | Invalid update. Supply exactly one of targetUrl or a complete document target containing documentId. |  -  |
**401** | Authentication is required. |  -  |
**403** | The caller lacks permission to update the link or access the resulting document target. |  -  |
**404** | The short link was not found for the specified site, or the resulting document, artifact, or version was not found. |  -  |

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

