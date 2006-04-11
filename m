Message-ID: <443C3AC4.8090407@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604082037.30399.dan@dennedy.org>
In-Reply-To: <200604082037.30399.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 11 16:25:02 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

>> The response data of a response after an INTERIM response is discarded
>> in the receive handler. this patch fixes this.
> applied

I'm still having problems with an interim response. The device first 
sends interim and as next message the 'implemented/stable' response. I 
have control over the device so I'm pretty sure what's the device is doing.

In the debugger I see that the first response is correctly identified as 
interim. As next (1), poll is executed and the next two condition are 
true and the most inner if body is exectured (2).  Though it seems as 
the correct response is never copied into the fcp_response struct 
because the value of first quadlet in the response stays the same, it 
just swapped big/little endian again. Then the while condition does not 
hold anymore and the loop is terminated (3).


if (response != NULL) {
   while (AVC1394_MASK_RESPONSE(response[0]) == 
AVC1394_RESPONSE_INTERIM)  { // (3)
     if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {    // (1)
       if (raw1394_poll.revents & POLLIN) {
         raw1394_loop_iterate(handle);
         response = fr->data;
         ntohl_block(response, fr->length);                        // (2)
       }
     }
   }
}

I do not know where the problem is. Just wanted to report my findings.

daniel




