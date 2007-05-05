Message-ID: <463C982F.3040709@s5r6.in-berlin.de>
Date: Sat, 05 May 2007 16:43:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de> <463B172C.5030705@joow.be>
	<59ad55d30705041732j4ebfd707ra9ea972fe726d976@mail.gmail.com>
	<463C5A44.6070206@joow.be>
In-Reply-To: <463C5A44.6070206@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Pieter Palmers wrote:
[...]
> the problem for me ATM is that I don't have a clear
> view on our needs regarding this API (yet).
[...]
> I think that it might be a good idea to keep a new API volatile until it
> is used, so that we don't need workarounds for possible API
> shortcomings. I think I can commit myself to porting the FreeBoB/FFADO
> code over the summer (starting mid-july).

Phasing out the present stack will take some time anyway.  Juju's kernel
ABI and the respective library APIs can stay more or less volatile as
long as Juju didn't fully replace the present stack.  Or even longer
than that if necessary, except in the parts which serve upwards
compatibility.
-- 
Stefan Richter
-=====-=-=== -=-= --=-=
http://arcgraph.de/sr/



