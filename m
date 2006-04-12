Message-ID: <443D2B0E.8090600@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604082037.30399.dan@dennedy.org> <443C3AC4.8090407@monom.org> <443CC4BE.1060600@joow.be>
In-Reply-To: <443CC4BE.1060600@joow.be>
Content-Type: multipart/mixed;
 boundary="------------050702070204010709070803"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 12 09:31:03 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Daniel Wagner <wagi@monom.org>, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------050702070204010709070803
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Pieter Palmers wrote:
> Daniel Wagner wrote:
> 
>>>> The response data of a response after an INTERIM response is discarded
>>>> in the receive handler. this patch fixes this.
>>>
>>>
>>> applied
>>
>>
>>
>> I'm still having problems with an interim response. The device first 
>> sends interim and as next message the 'implemented/stable' response. I 
>> have control over the device so I'm pretty sure what's the device is 
>> doing.
>>
>> In the debugger I see that the first response is correctly identified 
>> as interim. As next (1), poll is executed and the next two condition 
>> are true and the most inner if body is exectured (2).  Though it seems 
>> as the correct response is never copied into the fcp_response struct 
>> because the value of first quadlet in the response stays the same, it 
>> just swapped big/little endian again. Then the while condition does 
>> not hold anymore and the loop is terminated (3).
>>
>>
>> if (response != NULL) {
>>   while (AVC1394_MASK_RESPONSE(response[0]) == 
>> AVC1394_RESPONSE_INTERIM)  { // (3)
>>     if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {    // (1)
>>       if (raw1394_poll.revents & POLLIN) {
>>         raw1394_loop_iterate(handle);
>>         response = fr->data;
>>         ntohl_block(response, fr->length);                        // (2)
>>       }
>>     }
>>   }
>> }
>>
>> I do not know where the problem is. Just wanted to report my findings.
> 
> 
> I think this is the problem:
> 
> avc1394_internal.c:92
> 
> if (fr->length == 0) {
>     if ( *((quadlet_t*)data) != 0 )
>         fr->length = (length + sizeof(quadlet_t) - 1) / sizeof(quadlet_t);
>     else
>         fr->length = 0;
>     memcpy(fr->data, data, length);
> }
> 
> So the length field of the response buffer should be reset to 0 before 
> each raw1394_loop_iterate().
> 
> Try if this helps:
>        if (raw1394_poll.revents & POLLIN) {
> +        fr->length=0;
>          raw1394_loop_iterate(handle);
>          response = fr->data;
>          ntohl_block(response, fr->length);
>        }
> 
> I don't have time now to check this myself, and its just a hunch.
> 

I have reviewed the code, and I found the problem. Apparently I didn't 
sumbit the whole patch, or I detected the problem myself and corrected 
it on my local copy only, without sending in a patch.

Anyway, I attached the diff of my current tree to CVS to this mail. It 
basically implements what I described in my previous mail.

Sorry,

Pieter

--------------050702070204010709070803
Content-Type: text/x-patch;
 name="interim_part2.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="interim_part2.patch"

Index: libavc1394/avc1394_simple.c
===================================================================
RCS file: /cvsroot/libavc1394/libavc1394/libavc1394/avc1394_simple.c,v
retrieving revision 1.19
diff -u -r1.19 avc1394_simple.c
--- libavc1394/avc1394_simple.c	23 Mar 2006 07:04:58 -0000	1.19
+++ libavc1394/avc1394_simple.c	12 Apr 2006 16:28:36 -0000
@@ -129,6 +129,9 @@
 #ifdef DEBUG
 				fprintf(stderr,"INTERIM\n");
 #endif
+				response = 0;
+				fr.length = 0;
+
 				if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
 					if (raw1394_poll.revents & POLLIN) {
 						raw1394_loop_iterate(handle);
@@ -212,6 +215,9 @@
 #ifdef DEBUG
 				fprintf(stderr,"INTERIM\n");
 #endif
+				response = NULL;
+				fr->length = 0;
+
 				if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {
 					if (raw1394_poll.revents & POLLIN) {
 						raw1394_loop_iterate(handle);


--------------050702070204010709070803--



