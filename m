Date: Wed, 11 Nov 2015 22:17:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20151111221713.07216c3b@kant>
In-Reply-To: <20151111221016.15869f16@kant>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
	<20151105152732.2477bdbf@kant> <563B6A40.5090005@gmail.com>
	<20151111193236.47221687@kant> <1447272164.2683.6.camel@gmail.com>
	<20151111215956.6237d09c@kant> <20151111221016.15869f16@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 11 Stefan Richter wrote:
> On Nov 11 Stefan Richter wrote:
> >   - At first the code had a bug.  The topology analysis does not work if
> >     generation N is compared with generation N+2 or later.  So we added
> >     the check at the top of detection of new/old/gone nodes which discards
                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> >     prior topology data if generations are discontinuous.

Operating the X11 clipboard while influenza challenged...
I meant to say "fw_core_handle_bus_reset()" there.

> commit a5c7f4710fba
> 
> >   - I added the "reviving" code (which to this day contains mistakes, at
> >     last the one that is apparently addressed by your patch from March 8
> >     2014).
> 
> commit 3d36a0df3b47
> Its changelog lists some more scenarios in addition to those which I
> recalled in the parent post.
-- 
Stefan Richter
-=====-===== =-== -=-==
http://arcgraph.de/sr/



