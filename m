Message-ID: <41745E37.7030501@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: libiec61883 update
References: <1093658780.8987.11.camel@localhost.localdomain>	 <20040924085304.0841987e.hvilleneuve@cvds.com>	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>	 <20040929001232.2faaf045.hugo@hugovil.com>	 <20041006004025.50067944.hugo@hugovil.com>	 <1097128768.3676.8.camel@localhost.localdomain>	 <20041007084837.6a623d44.hugo@hugovil.com>	 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>	 <20041017124151.1d30f4d4.hugo@hugovil.com> <1098038977.5116.21.camel@localhost.localdomain>
In-Reply-To: <1098038977.5116.21.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 17:23:03 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Hugo Villeneuve <hugo@hugovil.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Sun, 2004-10-17 at 12:41 -0400, Hugo Villeneuve wrote:
> 
>>Hi Dan,
>>  I finally decided to write a small daemon program to host the plugs.
>>So far, everything seems to be working fine with it, although I did
>>not ran extensive tests (but it works well with two different types of
>>FireWire audio devices). If anyone is interested in testing/using it,
>>here is the project page for it:
>>
>>      http://www.hugovil.com/en/fwplugd/
> 
> 
> I get an error when trying to access this:
> The connection was refused when trying to contact www2.hugovil.com:8080.
> 
> 
>>  So, what remains to be done to prepare the first release of libiec61883?
> 
> 
> Release new libraw1394. Also, I still need to debug what is going wrong
> with DV transmission. I am working on this today some. I might want to
> add some header documentation.

Dan,

If you're doing a new libraw1394 release, please consider bumping the 
release to at least 1.1.0.  The current release tarball version is 
0.10.1 I believe, but the configure.in file says it's 1.0.0 and this is 
what's used in the generated pkg-config file and version.c.  Bumping the 
version like that will probably look odd, but it's the only way to clear 
up the version mess that's in libraw1394 now.

cheers,
Kristian



