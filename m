Message-ID: <4BC353EC.3070402@s5r6.in-berlin.de>
Date: Mon, 12 Apr 2010 19:10:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4] firewire: ohci: fix up configuration of TI chips
References: <4BB4B12F.80600@ladisch.de> <4BC064A5.7080009@s5r6.in-berlin.de>
	<tkrat.737a212fca8195c5@s5r6.in-berlin.de>
	<4BC2DA80.8050406@ladisch.de>
In-Reply-To: <4BC2DA80.8050406@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> I finally managed to push the following patches of yours out to
>> linux1394-2.6.git:
> 
> Thanks!
> 
> Just in time for my next batch ...

I haven't tried them but they look good and safe.  I consider to put
them into a branch sideways of master to submit them earlier.  (I
planned to send a pull request with the first few commits of current
master these days; perhaps I bundle these ones up too.)

Well, 2/4 is not too critical but if it goes in now, a userspace driver
which deeply cared could detect the presence of -EBUSY in the set of
@channel return values by means of the ABI version, which was
incremented to 3 in 2.6.34(-rc1).
-- 
Stefan Richter
-=====-==-=- -=-- -==--
http://arcgraph.de/sr/



