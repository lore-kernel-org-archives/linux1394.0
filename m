Date: Fri, 25 Sep 2026 08:17:46 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [GIT PULL] firewire fixes for v7.3-rc5
Message-ID: <20260924231746.GA344870@sakamocchi.jp>
References: <20260924032636.GA314300@sakamocchi.jp>
 <CAHk-=wjRVQhcCGHCA9LL6oPf5CQe2Sw2ru_Bm-qJz_bp-dZVmg@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAHk-=wjRVQhcCGHCA9LL6oPf5CQe2Sw2ru_Bm-qJz_bp-dZVmg@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stable@vger.kernel.org

On Thu, Sep 24, 2026 at 06:07:48AM -0700, Linus Torvalds wrote:
> On Wed, 23 Sept 2026 at 20:26, Takashi Sakamoto <o-takashi@sakamocchi.jp> wrote:
> >
> >   git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.3-rc5
> 
> That's actually not a signed tag.
> 
> Can you please re-do it with the proper pgp signing?
> 
>                Linus

Oops. Indeed, the tag is never signed. I overlooked a mistake when updating
my local tool to create releases. Thank you for pointing it out.

I correct the tag with my signature, and pushed. Would you please apply it
to your tree, instead?


The following changes since commit 93f51579e7df248780214094418f205253383cc5:

  Linux 7.3-rc4 (2026-09-20 13:48:15 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.3-rc5

for you to fetch changes up to c6b51091cafff9ce6c03c1416aa13864d17ab97c:

  firewire: cdev: fix back-transition for iso_resource_auto client resource (2026-09-23 09:20:17 +0900)

----------------------------------------------------------------
firewire fixes for 7.3-rc5

Fix a race in the cdev layer that can cause a fw_iso_resource_auto object
to transition back to a previous state. This can happen when a file
descriptor is closed while the work item for the object is running. The
race can leak several memory objects, including client object itself.
This fix should be applied to 7.2 kernel or later.

----------------------------------------------------------------
Takashi Sakamoto (1):
      firewire: cdev: fix back-transition for iso_resource_auto client resource

 drivers/firewire/core-cdev.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)


Thanks

Takashi Sakamoto



