From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <443CC4BE.1060600@joow.be> <443D2B0E.8090600@joow.be>
In-Reply-To: <443D2B0E.8090600@joow.be>
MIME-Version: 1.0
Message-Id: <200604121150.15347.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 12 11:55:07 2006
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Daniel Wagner <wagi@monom.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wednesday 12 April 2006 09:30, Pieter Palmers wrote:
> Pieter Palmers wrote:
> > Daniel Wagner wrote:
> >>>> The response data of a response after an INTERIM response is discarded
> >>>> in the receive handler. this patch fixes this.
> >>>
> >>> applied
> >>
> >> I'm still having problems with an interim response. The device first
> >> sends interim and as next message the 'implemented/stable' response. I
> >> have control over the device so I'm pretty sure what's the device is
> >> doing.
> >>
> >> In the debugger I see that the first response is correctly identified
> >> as interim. As next (1), poll is executed and the next two condition
> >> are true and the most inner if body is exectured (2).  Though it seems
> >> as the correct response is never copied into the fcp_response struct
> >> because the value of first quadlet in the response stays the same, it
> >> just swapped big/little endian again. Then the while condition does
> >> not hold anymore and the loop is terminated (3).
> >>
> >>
> >> if (response != NULL) {
> >>   while (AVC1394_MASK_RESPONSE(response[0]) ==
> >> AVC1394_RESPONSE_INTERIM)  { // (3)
> >>     if ( poll( &raw1394_poll, 1, AVC1394_POLL_TIMEOUT) > 0 ) {    // (1)
> >>       if (raw1394_poll.revents & POLLIN) {
> >>         raw1394_loop_iterate(handle);
> >>         response = fr->data;
> >>         ntohl_block(response, fr->length);                        // (2)
> >>       }
> >>     }
> >>   }
> >> }
> >>
> >> I do not know where the problem is. Just wanted to report my findings.
> >
> > I think this is the problem:
> >
> > avc1394_internal.c:92
> >
> > if (fr->length == 0) {
> >     if ( *((quadlet_t*)data) != 0 )
> >         fr->length = (length + sizeof(quadlet_t) - 1) /
> > sizeof(quadlet_t); else
> >         fr->length = 0;
> >     memcpy(fr->data, data, length);
> > }
> >
> > So the length field of the response buffer should be reset to 0 before
> > each raw1394_loop_iterate().
> >
> > Try if this helps:
> >        if (raw1394_poll.revents & POLLIN) {
> > +        fr->length=0;
> >          raw1394_loop_iterate(handle);
> >          response = fr->data;
> >          ntohl_block(response, fr->length);
> >        }
> >
> > I don't have time now to check this myself, and its just a hunch.
>
> I have reviewed the code, and I found the problem. Apparently I didn't
> sumbit the whole patch, or I detected the problem myself and corrected
> it on my local copy only, without sending in a patch.
>
> Anyway, I attached the diff of my current tree to CVS to this mail. It
> basically implements what I described in my previous mail.

No, you had sent the patch and I have already committed everything in it 
including what I see in the latest resent patch, but anonymous CVS at SF is 
horribly out-of-date. Is that the confusion? 
I want to kick out a new libavc1394 release ASAP to help out FreeBoB users 
because of this problem. Am I being overly optimistic that they will not need 
a CVS HEAD version for a while? I could make CVS snapshots available, but I'd 
probably end up doing them manually, so I may as well make releases :-).

I will wait for Daniel to confirm the patch Pieter just resent resolves the 
problem before the release....



