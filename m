Message-ID: <45F0C46F.6040001@s5r6.in-berlin.de>
Date: Fri, 09 Mar 2007 03:20:31 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>	
	<45EF47C8.3070006@s5r6.in-berlin.de>	
	<45EF4DDF.20708@s5r6.in-berlin.de>
	<59ad55d30703081146p666a7a56md059d37c414aa4cb@mail.gmail.com>
In-Reply-To: <59ad55d30703081146p666a7a56md059d37c414aa4cb@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> Here's the 300 lines of code to make HAL
> parse the config roms and assign capabilities based on the protocols a
> device supports:
[...]
> if upstream projects such as HAL
> does the right thing out of the box, it basically "just works" anyway,

Good, then that's already covered.

(Assuming that HAL can be made to work. My personal experience: So far I
only tested a version from a few months ago and it always began to
prevent device symlink creation after a few usb-storage hotplugs. I have
to try again some time.)
-- 
Stefan Richter
-=====-=-=== --== -=--=
http://arcgraph.de/sr/



