From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: problem with installation
Date: Mon, 31 Mar 2008 11:46:19 -0400
References: <47F102AB.5050303@fias.uni-frankfurt.de>
In-Reply-To: <47F102AB.5050303@fias.uni-frankfurt.de>
MIME-Version: 1.0
Message-Id: <200803311146.19847.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Sohrab Saeb <saeb@fias.uni-frankfurt.de>

On Monday 31 March 2008 11:26:35 am Sohrab Saeb wrote:
> Dear Dan,
>
> I've just downloaded the latest version of libraw1394 and I want to
> install it on my system. I don't have root access to my system but I
> have a home directory on the network where I'm supposed to install the
> library.
> I run these commands:
> ./configure
> make
> make install
>
> All commands apparently work, but the "make install" command stops with
> this error message:
>
> /usr/bin/install: cannot create regular file
> `/usr/local/lib/libraw1394.so.8.2.0': Permission denied
>
> I'm new in Linux and I don't know where I should make a change. I would
> really appreciate your help.

You're building as a normal user. Normal users can't write to system 
directories like /usr/local/lib/. You need to elevate your privs to do the 
install. If you have root access, then:

su -c 'make install'

or if you have sudo privs:

sudo make install

But honestly, if you don't even know such basics as these, I'm a little scared 
to see you building and installing from sources instead of just using your 
distribution's provided packages...

-- 
Jarod Wilson
jwilson@redhat.com



