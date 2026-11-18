# Logs

**logs** is the log box: an Efrafa Labs Agentic Blockchain appliance that security bought. Vendor managed, no shell access ([manual](http://internet/vendor/efrafa.md)). web1 and the client send it everything.

It's the only place web1's logs are kept. Search them with Efrafa Insight: <http://logs/>, login efrafa / efrafa. From a terminal there's an API (section 5.7 of the manual):

```
curl -s -u efrafa:efrafa 'http://logs/api/search?host=web1&since=1h&q=nginx'
```
