Subject: Re: lockdep false positive? -- firewire-core transaction timer vs.
	scsi-core host lock
From: Peter Zijlstra <peterz@infradead.org>
In-Reply-To: <4C6BA757.7050108@ladisch.de>
References: <tkrat.1e48e021935dc8b7@s5r6.in-berlin.de>
	<20100817143509.GC2838@zhy> <4C6AB76C.9060809@s5r6.in-berlin.de>
	<4C6B8562.1070902@ladisch.de> <1282121942.1926.3552.camel@laptop>
	<4C6BA757.7050108@ladisch.de>
Date: Wed, 18 Aug 2010 11:43:04 +0200
Message-ID: <1282124584.1926.3641.camel@laptop>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux-kernel@vger.kernel.org, Yong Zhang <yong.zhang0@gmail.com>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net, Thomas Gleixner <tglx@linutronix.de>

On Wed, 2010-08-18 at 11:26 +0200, Clemens Ladisch wrote:
> Anyway, my first patch was crap because the loop isn't actually
> necessary.

Ok, without loop its all fine with me ;-)



