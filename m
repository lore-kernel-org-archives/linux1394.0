Date: Tue, 10 Apr 2012 22:08:11 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120410220811.083f5e34@stein>
In-Reply-To: <4F847673.6050709@free-h.org>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net

On Apr 10 Anael wrote:
> I was able to clone the git repository for the kernel (following 
> https://wiki.ubuntu.com/Kernel/Dev/KernelGitGuide?action=show&redirect=KernelTeam%2FKernelGitGuide 
> ).
> But now, i'm unable to apply correctly the diff file.
> 
> I try to make a patch with Marc's code, but I sure I made mistake.
> 
> So, I prefer not to try to compile my own home (breaked) kernel.
> 
> If anyone is able to provide me a guideline to apply the patch or an 
> help in order to test the kernel with Marc's patch, it should be 
> appreciate !

You can download the patch file here:
http://user.in-berlin.de/~s5r6/linux1394/pending/firewire-ohci-handle-register-access-failure-in-sclk-domain.patch

In the git tree, you can for example switch from the current branch to a
new one by
  git checkout -b mine
or from a specific version to a new branch by
  git checkout -b mine Ubuntu-X.Y.Z

Then try to apply the downloaded patch by
  git am ~/firewire-ohci-handle-register-access-failure-in-sclk-domain.patch

If "git am ..." worked without complaining, configure + build + install + boot
the kernel.

I started to clone git://kernel.ubuntu.com/ubuntu/ubuntu-precise.git just now
and will check myself whether the patch applies that way.  I wrote the patch
against Linus 3.4-rc1.  According to what I see in the Ubuntu gitweb, I should
make sure that the patch applies to a 3.2.y series kernel...

I will post what I find out. :-)
-- 
Stefan Richter
-=====-===-- -=-- -=-=-
http://arcgraph.de/sr/

