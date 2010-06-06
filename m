Message-ID: <4C0BAE82.9090504@s5r6.in-berlin.de>
Date: Sun, 06 Jun 2010 16:19:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update] firewire: expose extended tcode of incoming lock
	requests to (userspace) drivers
References: <20100518145732.GA18788@redhat.com>
	<tkrat.3f11c97eae129821@s5r6.in-berlin.de>
	<tkrat.eec61970a72640ee@s5r6.in-berlin.de>
In-Reply-To: <tkrat.eec61970a72640ee@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> On  5 Jun, Stefan Richter wrote:
>> Date: Tue, 18 May 2010 10:57:33 -0400
>> From: Jay Fenlason <fenlason@redhat.com>
>>
>> When a remote device does a LOCK_REQUEST, the core does not pass
>> the extended tcode to userspace.  This patch makes it use the
>> juju-specific tcodes listed in firewire-constants.h for incoming
>> requests.
>>
>> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
>>
>> This matches how tcode in the API for outbound requests is treated.
>> Affects kernelspace and userspace drivers alike, but at the moment there
>> are no kernespace drivers that receive lock requests.
>>
>> Split out from a combo patch, slightly reordered, changelog reworded.
>>
>> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> 
> PS:  We break compatibility here, but I think the impact is so minuscule
> that it does not justify any kind of forwards/ backwards compatibility
> measures.

PPS:  On second thought, we could as well solve it in a forwards/
backwards compatible way.  There is still the issue to be solved that
target-type drivers need to know card--node_id--generation of a
requester, in order to be able to subsequently send requests to the ex
requester themselves.  For this, either a new ioctl or a new event is
needed.  The new ioctl or new event could carry also the extended tcode.

Nonetheless, (1.) the compatibility issue is not a big one to loose
sleep over, and (2.) the juju-specific pseudo tcodes that incorporate
extended_tcode seem quite convenient.
-- 
Stefan Richter
-=====-==-=- -==- --==-
http://arcgraph.de/sr/



