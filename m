Message-ID: <4879E8F6.1030700@s5r6.in-berlin.de>
Date: Sun, 13 Jul 2008 13:37:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>
	<4879DCAA.3080707@joow.be>
In-Reply-To: <4879DCAA.3080707@joow.be>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> How may applications already use the new stack? Especially ISO 
> applications?

All
   - libdc1394 v2 clients (if libdc1394 is compiled for juju)
   - libraw1394 clients (if libraw1394 is patched for juju or
     checked out from Dan's git repo)
but of course only within the current limitations of the stack and the 
two libraries' juju backends.

libraw1394 clients written for v1.x of the libraw1394 API won't make use 
of the new stack's split buffer feature (because raw1394 doesn't provide 
it), right?

> Does the new stack already support sending on multiple channels?

At the moment, the character device file interface limits an open()er to 
one isochronous context (either a receive or a transmit context).  So if 
a client wants to transmit to multiple channels, it needs to open a 
character device file multiple times or different character device files.

However, allowing multiple iso contexts per open()er should merely be a 
matter of extending the house-keeping in the fw-cdev part of 
firewire-core a little bit.  The ABI format for userspace does not 
impose such a limit.
-- 
Stefan Richter
-=====-==--- -=== -==-=
http://arcgraph.de/sr/



