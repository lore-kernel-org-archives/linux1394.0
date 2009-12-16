Message-ID: <4B28A3F6.3060302@s5r6.in-berlin.de>
Date: Wed, 16 Dec 2009 10:10:14 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>	<4B22E745.3010301@s5r6.in-berlin.de>	<20091214180514.GB25080@redhat.com>
	<4B26A676.6060500@s5r6.in-berlin.de> <4B274B4A.4040608@ladisch.de>
	<4B27E211.1040407@s5r6.in-berlin.de> <4B289EF7.7020202@ladisch.de>
In-Reply-To: <4B289EF7.7020202@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
>> The kernel can't guess whether anybody filled in a channel number in
>> error or with malicious intent.
> 
> I thought about the normal case where the application would be
> responsible for allocating the channel at the IRM and where the kernel
> could check that it did, but there are indeed other cases.

It is not possible to check who allocated what at the IRM.  Not for the
kernel, not for anything else except for a FireWire bus analyzer.

And even if it was possible, it still differs between high-level
protocols which agent is responsible for iso resource allocation.
-- 
Stefan Richter
-=====-==--= ==-- =----
http://arcgraph.de/sr/



