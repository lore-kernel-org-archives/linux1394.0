Subject: Re: config ROM access by libraw1394 (was Re: SBP-2 target
	implementation)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42AA91F8.8090902@s5r6.in-berlin.de>
References: <5b45756a0506091219539cb86b@mail.gmail.com>
	 <1118369002.11650.5.camel@localhost.localdomain>
	 <42A93C15.8040804@s5r6.in-berlin.de>
	 <1118449542.11646.16.camel@localhost.localdomain>
	 <42AA91F8.8090902@s5r6.in-berlin.de>
Message-Id: <1118842755.6082.57.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 15 06:47:18 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, 2005-06-11 at 09:25 +0200, Stefan Richter wrote:
> 1. add the new API,
> 2. keep 50% of the old API in the long run (raw1394_get_config_rom),
> 3. immediately deprecate the other 50% (raw1394_update_config_rom),
>     add warnings at compile time and run time of programs and of the
>     driver (cpp directives in libraw1394/raw1394.h, output to stderr,
>     output to syslog),
> 4. remove raw1394_update_config_rom in a few years?
Fine by me. #4 can be as short as one year - the nice thing about
versions is that someone can choose not to upgrade.





