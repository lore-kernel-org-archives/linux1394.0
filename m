Message-ID: <443CC4BE.1060600@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604082037.30399.dan@dennedy.org> <443C3AC4.8090407@monom.org>
In-Reply-To: <443C3AC4.8090407@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 12 02:14:08 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Daniel Wagner wrote:
>>> The response data of a response after an INTERIM response is discarded
>>> in the receive handler. this patch fixes this.
>>
>> applied
> 
> 
> I'm still having problems with an interim response. The device first 
> sends interim and as next message the 'implemented/stable' response. I 
> have control over the device so I'm pretty sure what's the device is doing.
> 
> In the debugger I see that the first response is correctly identified as 
> interim. As next (1), poll is executed and the next two condition are 
> true and the most inner if body is exectured (2).  Though it seems as 
> the correct response is never copied into the fcp_response struct 
> because the value of first quadlet in the response stays the same, it 
> just swapped big/little endian again. Then the while condition does not 
> hold anymore and the loop is terminated (3).
> 
> 
> if (response != NULL) {
>   while (AVC1394_MASK_RESPONSE(response[0]) == 
> AVC1394_RESPONSE_INTERIM)  { // (3)
>     if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {    // (1)
>       if (raw1394_poll.revents & POLLIN) {
>         raw1394_loop_iterate(handle);
>         response = fr->data;
>         ntohl_block(response, fr->length);                        // (2)
>       }
>     }
>   }
> }
> 
> I do not know where the problem is. Just wanted to report my findings.

I think this is the problem:

avc1394_internal.c:92

if (fr->length == 0) {
	if ( *((quadlet_t*)data) != 0 )
		fr->length = (length + sizeof(quadlet_t) - 1) / sizeof(quadlet_t);
	else
		fr->length = 0;
	memcpy(fr->data, data, length);
}

So the length field of the response buffer should be reset to 0 before 
each raw1394_loop_iterate().

Try if this helps:
        if (raw1394_poll.revents & POLLIN) {
+        fr->length=0;
          raw1394_loop_iterate(handle);
          response = fr->data;
          ntohl_block(response, fr->length);
        }

I don't have time now to check this myself, and its just a hunch.

Greets,

Pieter



