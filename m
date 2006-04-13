From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604121150.15347.dan@dennedy.org> <443DF3A9.7080805@monom.org>
In-Reply-To: <443DF3A9.7080805@monom.org>
MIME-Version: 1.0
Message-Id: <200604130003.21795.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 13 00:08:05 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wednesday 12 April 2006 23:46, Daniel Wagner wrote:
> >>> Try if this helps:
> >>>        if (raw1394_poll.revents & POLLIN) {
> >>> +        fr->length=0;
> >>>          raw1394_loop_iterate(handle);
> >>>          response = fr->data;
> >>>          ntohl_block(response, fr->length);
> >>>        }
>
> With this patch the message after the interim is correctly received.

I am sorry, but you were supposed to have tested the other patch recently sent 
by Pieter. The above was a miscommunication on the part of Pieter because he 
had temporarily forgotten about the other patch. IOW, you need to back out 
the above change, locate the patch that places "fr->length=0; fr->date=0;" 
*before* the if statement, apply it and test it. I hope that is clear!

> > No, you had sent the patch and I have already committed everything in it
> > including what I see in the latest resent patch, but anonymous CVS at SF
> > is horribly out-of-date. Is that the confusion?
>
> I have your changes in my sandbox. avc1394_simple has version 1.19

1.20 already contains the "fr->length=0; fr->date=0;" patch,
1.21 contains the new avc1394_transaction_block2() function.



