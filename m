From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: libiec61883 update
Message-Id: <20041101164622.79319b05.hugo@hugovil.com>
In-Reply-To: <1099178184.9917.13.camel@localhost.localdomain>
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
	<1099178184.9917.13.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  1 13:51:43 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 30 Oct 2004 19:16:24 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> I applied some of these...
> No, we are leaving ChangeLog and put a dist-hook into the tarball build
> that does a 'svn log' to generate the ChangeLog. NEWS is for high level
> release notes, which I have added for this release.

Ok, good.

> > -Put configuration files under the "config" directory to clean-up
> 
> I did not include this because I was taking the patch in pieces and I do
> not really see that much need for it. Less change is better at this time
> because I just want to get this released and focus on the more important
> issues such as versioning.

A lot of packages use such a config directory, it is just to have less files in the root directory. But it was only a suggestion.

As for the versioning, I would find it strange if it jumped from 0.10.1 to 1.1.0 ...

	Hugo.



