Date: Fri, 12 May 2023 18:36:03 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: linux-firewire-utils in git.kernel.org?
Message-ID: <20230512093603.GA901787@workstation>
References: <20230422010027.GA56586@workstation>
MIME-Version: 1.0
In-Reply-To: <20230422010027.GA56586@workstation>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: clemens@ladisch.de, cladisch@googlemail.com, linux1394-devel@lists.sourceforge.net

Hi,

Still no response, while I forked it to git.kernel.org for further
integration:

 * https://git.kernel.org/pub/scm/utils/ieee1394/linux-firewire-utils.git/

The crpp script is written by Python 2 language. Python 2 is outdated. I
rewrite it by C language and push to the repository.

On Sat, Apr 22, 2023 at 10:00:27AM +0900, Takashi Sakamoto wrote:
> Hi Clemens,
> 
> It takes a bit long time since I see you in open list last time. I wish
> you are still of good cheer.
> 
> I decide to take over maintenance of Linux FireWire subsystem[1] and I'm
> preparing stuffs for the work with help of kernel.org administrators. If
> thing goes well, I'll start my task in next merge window for Linux kernel
> v6.4.
> 
> Well, if you don't mind, let us move the upstream of your
> linux-firewire-utils? I already prepared repository directories for
> utilities of Linux 1394[2]. Your software would locates under the directory.
> 
> In the case, I can maintain your software on behalf of you if you don't
> mind. Especially, I need new version of the software including crpp
> written by Python 3 for my work.
> 
> I'm glad if receiving any of your reply.
> 
> 
> [1] https://lore.kernel.org/lkml/20230306035814.78455-1-o-takashi@sakamocchi.jp/
> [2] https://git.kernel.org/pub/scm/utils/ieee1394/


Thanks

Takashi Sakamoto



