Subject: Re: libiec61883 update
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041021225526.263311eb.hugo@hugovil.com>
References: <1093658780.8987.11.camel@localhost.localdomain>
	 <20040924085304.0841987e.hvilleneuve@cvds.com>
	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	 <20040929001232.2faaf045.hugo@hugovil.com>
	 <20041006004025.50067944.hugo@hugovil.com>
	 <1097128768.3676.8.camel@localhost.localdomain>
	 <20041007084837.6a623d44.hugo@hugovil.com>
	 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
	 <20041017124151.1d30f4d4.hugo@hugovil.com>
	 <1098038977.5116.21.camel@localhost.localdomain>
	 <41745E37.7030501@bitplanet.net>
	 <1098149275.2547.10.camel@localhost.localdomain>
	 <20041021225526.263311eb.hugo@hugovil.com>
Message-Id: <1099178184.9917.13.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 30 16:15:15 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: krh@bitplanet.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I applied some of these...

On Thu, 2004-10-21 at 22:55 -0400, Hugo Villeneuve wrote:

> -Added required ChangeLog file to remove warning when running autogen.sh

ok

>  Maybe the content of NEWS could be moved to the ChangeLog file. In
> NEWS, only
>  put the date of the release, with a note saying to see ChangeLog for
> details.

No, we are leaving ChangeLog and put a dist-hook into the tarball build
that does a 'svn log' to generate the ChangeLog. NEWS is for high level
release notes, which I have added for this release.

> -Put configuration files under the "config" directory to clean-up

I did not include this because I was taking the patch in pieces and I do
not really see that much need for it. Less change is better at this time
because I just want to get this released and focus on the more important
issues such as versioning.

> -Removed libraw1394.m4 from Makefile.am as suggested in recent emails.

yes, pkg-config only now - gives us less to maintain.

> -Added more complete clean and maintainer-clean commands to all 

I applied the maintainer-clean with Makefile.in; however, I will not
apply *~ to this or cleanfiles. These are a hacker's backups, and I am
not going to make build commands have a surprising side effect.





