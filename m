Message-ID: <3E247C00.1040607@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: updated versions of satsend/satget
References: <3E2338ED.4070603@keyww.com> <m3n0m42qk1.fsf@lugabout.jhcloos.org><3E23B1AD.3010906@keyww.com> <m33cnv318n.fsf@lugabout.jhcloos.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 14 13:08:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "James H. Cloos Jr." <cloos@jhcloos.com>
Cc: linux1394-devel@lists.sourceforge.net

James H. Cloos Jr. wrote:
>  >>>>> "Travis" == Travis Griggs <tgriggs@keyww.com> writes:
> 
> Travis> Any chance you can share what the compilation error is? :)
> 
> [BLUSH]  Yes, of course:
> 
> :; gcc -g -o satget satget.c -lraw1394
> satget.c:34: return-type is an incomplete type
> satget.c: In function `getHandler':
> satget.c:61: `RAW1394_ISO_OK' undeclared (first use in this function)
> satget.c:61: (Each undeclared identifier is reported only once
> satget.c:61: for each function it appears in.)
> satget.c:61: warning: `return' with a value, in function returning void
> 
> :; gcc -g -o satsend satsend.c -lraw1394
> satsend.c:38: return-type is an incomplete type
> satsend.c: In function `sendHandler':
> satsend.c:59: `RAW1394_ISO_OK' undeclared (first use in this function)
> satsend.c:59: (Each undeclared identifier is reported only once
> satsend.c:59: for each function it appears in.)
> satsend.c:59: warning: `return' with a value, in function returning void
> satsend.c: In function `main':
> satsend.c:88: storage size of `isoSpeed' isn't known
> satsend.c:103: `RAW1394_ISO_SPEED_100' undeclared (first use in this 
> function)
> satsend.c:104: `RAW1394_ISO_SPEED_200' undeclared (first use in this 
> function)
> satsend.c:105: `RAW1394_ISO_SPEED_400' undeclared (first use in this 
> function)
> 
> Travis> And just for grins, I'm curious what the result of 'locate
> Travis> libraw1394.a' is.
> 
> *THUNK*  (There, I did it for you.)
> 
> I found an old version in /usr/local; removing that fixed it.  It must
> have been a *very* old version....
> 
> I should have waited for updatedb to finish last night before
> concluding that I didn't have an old version already installed....

This is something that I think could be clearer in the libraw 
installation documentation. Debian distros (don't know about others) 
stick the libraw1394 stuff in /usr, not /usr/local as the autogen.sh 
defaults to. I know that I've heard a number of different tunes about 
where its _supposed_ to be, but the lay guy probably doesn't care. Using 
autogen.sh --prefix=/usr avoids this, but I've wondered a many a time, 
if that shouldn't be the default, instead of /usr/local.

I'm curious how much data you can get through it (satsend/satget) before 
it starts mismatching.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




