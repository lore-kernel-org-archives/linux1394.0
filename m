Message-ID: <43B516BD.1080204@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: patch for external build of linux1394 kernel modules
References: <43B2B08B.2010002@joow.be> <1135881396.8223.1.camel@grayson>
In-Reply-To: <1135881396.8223.1.camel@grayson>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 30 03:16:01 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <ben.collins@ubuntu.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:

>We can't put this in the kernel. For starters, the svn repo is no longer
>used.
>
>  
>
interesting...
Stefan's reply to my mail already indicated this, but I didn't know 
this. I checked my mailing list archive and had to dig deep to find 
this. It should be on the linux1394 website.

So that means that I have to go and checkout the git tree...

>Secondly, to build out-of-tree with any modules just do:
>
>cd module-dir
>make -C /path/to/kernel/source O=`pwd`
>
>It's that simple.
>
Great! I didn't know that. Thanks

Pieter



