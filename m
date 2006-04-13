From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604121150.15347.dan@dennedy.org> <443E0795.9000408@joow.be>
In-Reply-To: <443E0795.9000408@joow.be>
MIME-Version: 1.0
Message-Id: <200604130915.45238.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 13 09:21:04 2006
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Daniel Wagner <wagi@monom.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thursday 13 April 2006 01:11, Pieter Palmers wrote:
> Dan Dennedy wrote:
> > No, you had sent the patch and I have already committed everything in it
> > including what I see in the latest resent patch, but anonymous CVS at SF
> > is horribly out-of-date. Is that the confusion?
>
> Maybe we should change over to a sf.net subversion repository (for
> freebob)? The documentation says nothing about a sync delay for these
> servers. (whereas the CVS servers should have a sync delay of max 5
> hours... #define hour 600 * minute).

It is more like 5 days in my observation.

> It could be worth the try. I like subversion better anyway.

Me too. I just converted libavc1394 to subversion, and it is now available.



