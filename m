Subject: Re: [patch] add OpenGFS to comments of exclusive login
References: <20021012032251.22592.qmail@escalade.vistahp.com>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20021012032251.22592.qmail@escalade.vistahp.com>
Message-ID: <m365w7aecx.fsf@DK300KRH.bang-olufsen.dk>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 12 08:04:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Brian Jackson <brian@mdrx.com>
Cc: linux1394-devel@lists.sourceforge.net

"Brian Jackson" <brian@mdrx.com> writes:

> this is a patch to add the address for the OpenGFS project to the
> comment for the exclusive login section of sbp2.c * etc.). If you're
> running an sbp2 device that supports multiple logins,
> * and you're either running read-only filesystems or some sort of special
>  - * filesystem supporting multiple hosts, then set sbp2_exclusive_login to
> + * filesystem supporting multiple hosts (you can try OpenGFS. See
> + * opengfs.sourceforge.net for more info), then set sbp2_exclusive_login to
> * zero. Note: The Oxsemi OXFW911 sbp2 chipset supports up to four
> * concurrent logins. I figured since you mention filesystems maybe you
> could give an example. Please consider applying this. --Brian Jackson
> OpenGFS Project

Sure enough, I've added your comment about OpenGFS to sbp2.c  Btw your
patch was messed up by your mail client, see above.

Kristian




