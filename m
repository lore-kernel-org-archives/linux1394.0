Subject: Re: [PATCH] khpsbpkt exists on suspend
From: Nigel Cunningham <ncunningham@linuxmail.org>
Reply-To: ncunningham@linuxmail.org
In-Reply-To: <20041002083123.GB24322@suse.de>
References: <20040923221018.GA15788@suse.de>
	 <20041002083123.GB24322@suse.de>
Message-Id: <1096721851.18552.6.camel@desktop.cunninghams>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct  2 06:00:32 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

Hi.

On Sat, 2004-10-02 at 18:31, Olaf Hering wrote:
> sw-suspend does not work with our kernel.
> khpsbpkt will die because down_interruptible returns -EINTR on suspend.
> As a result, hpsb packet delivery will not work anymore after resume.

I've applied the fix to the suspend2 tree fwiw.

Nigel
-- 
Nigel Cunningham
Pastoral Worker
Christian Reformed Church of Tuggeranong
PO Box 1004, Tuggeranong, ACT 2901

Many today claim to be tolerant. True tolerance, however, can cope with others
being intolerant.




