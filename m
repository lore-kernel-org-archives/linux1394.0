Message-ID: <4E51650B.1060904@ladisch.de>
Date: Sun, 21 Aug 2011 22:05:31 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: byte swap capabilities of OHCI
References: <1bba6d0c-4509-4387-91a9-e38ae4d851a2@email.android.com>
	<1ca0e24b-faf3-4020-98b8-544a1685f6c9@email.android.com>
	<4E513F49.5040302@gatzka.org>
In-Reply-To: <4E513F49.5040302@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan@gatzka.org
Cc: linux1394-devel@lists.sourceforge.net

 > > Most hardware was designed and tested only on
 > > little-endian machines, so it's likely that some chips
 > > do not (correctly) implement this capability.

And the spec says:
| Support of this bit is optional for motherboard implementations and
| required for all other implementations.

(And in practice, makers of controller cards with a VIA chip use the
excuse "The PCI slot is on the motherboard, isn't it?")

 > That's a pity. Especially in the embedded area (where I'm typically
 > hanging around), using the byte swap capabilities might give some
 > performance boost.

On an embedded machine, you know which controller you are using, so
there is no danger of running into an unsupported capability
unexpectedly.

The OHCI driver already has a mechanism to cope with a big-endian
controller that doesn't do little-endian in some cases
(cond_le32_to_cpu).  You could add a configuration switch to do
something similar for all accesses to fields affected by noByteSwapData.


Regards,
Clemens



