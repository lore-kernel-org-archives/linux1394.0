From: Adrian Bunk <bunk@stusta.de>
Subject: 2.6.16-rc1-mm5: drivers/ieee1394/oui O=... builds broken
Message-ID: <20060203212507.GR4408@stusta.de>
References: <20060203000704.3964a39f.akpm@osdl.org>
MIME-Version: 1.0
In-Reply-To: <20060203000704.3964a39f.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  3 15:08:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, bcollins@debian.org, scjody@modernduck.com
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, sam@ravnborg.org

On Fri, Feb 03, 2006 at 12:07:04AM -0800, Andrew Morton wrote:
>...
> Changes since 2.6.15-mm4:
>...
>  git-ieee1394.patch
>...
>  Git trees
>...

<--  snip  -->

...
  OUI2C   drivers/ieee1394/oui.c
/bin/sh: drivers/ieee1394/oui2c.sh: No such file or directory
make[3]: *** [drivers/ieee1394/oui.c] Error 127

<--  snip  -->


The change that broke it is:


 quiet_cmd_oui2c = OUI2C   $@
-      cmd_oui2c = $(CONFIG_SHELL) $(srctree)/$(src)/oui2c.sh < $< > $@
+      cmd_oui2c = $(CONFIG_SHELL) $(src)/oui2c.sh < $< > $@


cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




