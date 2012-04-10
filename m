Date: Tue, 10 Apr 2012 22:25:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120410222509.441742aa@stein>
In-Reply-To: <20120410220811.083f5e34@stein>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net

On Apr 10 Stefan Richter wrote:
> You can download the patch file here:
> http://user.in-berlin.de/~s5r6/linux1394/pending/firewire-ohci-handle-register-access-failure-in-sclk-domain.patch
[...]
> If "git am ..." worked without complaining, configure + build + install + boot
> the kernel.
> 
> I started to clone git://kernel.ubuntu.com/ubuntu/ubuntu-precise.git just now
> and will check myself whether the patch applies that way.  I wrote the patch
> against Linus 3.4-rc1.  According to what I see in the Ubuntu gitweb, I should
> make sure that the patch applies to a 3.2.y series kernel...

Okay, that didn't work right away.  Unless Ming Lei already has a kernel
image, I will set up something tomorrow which you can pull cleanly into the
ubuntu-precise.git tree, if this is the tree from which you want to build.
-- 
Stefan Richter
-=====-===-- -=-- -=-=-
http://arcgraph.de/sr/

