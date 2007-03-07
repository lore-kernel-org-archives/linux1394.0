Message-ID: <45EF4DDF.20708@s5r6.in-berlin.de>
Date: Thu, 08 Mar 2007 00:42:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
	<45EF47C8.3070006@s5r6.in-berlin.de>
In-Reply-To: <45EF47C8.3070006@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Kristian Høgsberg wrote:
>>>  - Is there a security concept? (Distributors want one.)
>> There is indeed, more so than what the old stack provides.  When
>> access to each device is split out to individual device files, we can
>> control access on a per-device basis.  udev or hal can assign
>> permissions to devices according to the policy distributors decide to
>> implement.  Access to storage devices can be locked down completely,
>> while cameras automatically are chown'ed to the session user.  The way
>> this works with the libraw1394 emulation is that storage devices just
>> appear as dead nodes and IO to them fails with no ack.

One more problem: Authors and maintainers of these policy scripts have
to have a reasonable knowledge of a variety of FireWire based protocols.

Dan's proposed but not yet finally implemented solution for the mainline
stack, based on Linux Capabilities, would keep security policy to a
large part in the kernel and thus lessen the burden on distributors to
get it right.

So, each of these approaches comes with costs. (Duh.)
-- 
Stefan Richter
-=====-=-=== --== -=---
http://arcgraph.de/sr/



