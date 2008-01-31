Subject: Re: Firewire command testing
From: Sean Bruno <sean.bruno@dsl-only.net>
In-Reply-To: <1201804668.3574.2.camel@home-desk>
References: <1201804668.3574.2.camel@home-desk>
Date: Thu, 31 Jan 2008 14:05:42 -0800
Message-Id: <1201817142.3574.11.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


On Thu, 2008-01-31 at 10:37 -0800, Sean Bruno wrote:
> Is there a utility for testing firewire command to a target?  I have a
> linux box connected to an SBP2 target and I would like to send specific
> SBP2 commands(target reset, lun reset, task set reset etc...).
> 
> Sean
> 
> 
Thoughts folks?


I've tried three of the tools listed on
http://www.linux1394.org/links.php#software and all three fail to
compile on my Fedora 8 x86_64 box with libraw1394 version
libraw1394-1.3.0-3.fc8

It appears that firecontrol and gscanbus can't find appropriate symbols
in my libraries during the configure stage:

firecontrol:
checking for a readline compatible library... no
checking for raw1394_phy_packet_write in -lraw1394... no
configure: error: need libraw1394 0.10.0 or later

gscanbus:
checking for raw1394_new_handle in -lraw1394... no
configure: error: need libraw1394 from 18.01.2001 or newer

The ieee1394diag package fails configure on the c++ compiler:
checking how to run the C preprocessor... gcc -E
checking for g++... no
checking for c++... no
checking for gpp... no
checking for aCC... no
checking for CC... no
checking for cxx... no
checking for cc++... no
checking for cl... no
checking for FCC... no
checking for KCC... no
checking for RCC... no
checking for xlC_r... no
checking for xlC... no
checking whether we are using the GNU C++ compiler... no
checking whether g++ accepts -g... no
checking dependency style of g++... none
checking how to run the C++ preprocessor... /lib/cpp
configure: error: C++ preprocessor "/lib/cpp" fails sanity check




