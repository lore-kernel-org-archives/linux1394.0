Subject: Re: Content of buffer for receive_multichannel ctx in userspace
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
 <alpine.DEB.2.21.1902111017450.3243@laptop>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
Date: Mon, 11 Feb 2019 08:47:40 +0100
MIME-Version: 1.0
In-Reply-To: <alpine.DEB.2.21.1902111017450.3243@laptop>
Content-Language: en-US
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
> By the way, do you know any userspace application as examples of
> multichannel (buffer-fill) mode?

I am not aware of any; it looks you are the first.

> I have some difficulty to handle any packet cross boundary of the end
> of buffer chunk...

I think you need a separate buffer for a single packet.  In the
completion handler, copy data into that buffer, until you reach the end
of either the packet or the chunk.  Repeat until you have reached the
end of the chunk.


Regards,
Clemens



