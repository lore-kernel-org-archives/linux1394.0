Message-ID: <3F217A39.2020803@rogers.com>
From: gaxt <gaxt@rogers.com>
MIME-Version: 1.0
Subject: Re: Firewire
References: <20030725041234.GX1512@phunnypharm.org> <20030725053920.GH23196@ruvolo.net> <20030725133438.GZ1512@phunnypharm.org> <20030725142907.GI23196@ruvolo.net> <20030725142926.GD1512@phunnypharm.org> <20030725154009.GF1512@phunnypharm.org> <20030725160706.GK23196@ruvolo.net> <20030725161803.GJ1512@phunnypharm.org> <1059155483.2525.16.camel@torrey.et.myrio.com> <20030725181303.GO23196@ruvolo.net> <20030725181252.GA607@phunnypharm.org>
In-Reply-To: <20030725181252.GA607@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 25 11:33:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Torrey Hoffman <thoffman@arnor.net>, Sam Bromley <sbromley@cogeco.ca>, Linux Kernel <linux-kernel@vger.kernel.org>, linux firewire devel <linux1394-devel@lists.sourceforge.net>

Do we put this on virgin ieee1394 or on top of the last patch?

Ben Collins wrote:
> Give this a try. It converts the abort_timedouts to a timer that runs
> every 50ms while packets are pending. I'd bet this will increase
> performance a good bit for 1394.
> 
> Expect some offsets for this patch, but it should apply without rejects.




