Message-ID: <A11077E28200D51182EA00D0B775525306A57DD2@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: RE: [PATCH] Link Fragmentation support for eth1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 07:36:09 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Ben Collins' <bcollins@debian.org>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, 'Ramanathan' <rajamd@india.hp.com>

Hi Ben,

> 
> I'd like to see the eth1394 driver add it's own IP/1394 unit directory
> to whatever host it is using. Putting things like this in OHCI-1394 is
> not the proper thing to do since ohci1394 by itself is not IP/1394
> capable. Loading eth1394 should enable this unit-directory.
> 

Yes, that would be the correct (and should be the final) solution to the 
problem. We tried that out to see if it works. I feel in the current 
code-base there's no generic config-rom manipulation API which allows 
a driver to do something like:
  get host's config-rom
  add unit-directory
  add textual leaf
  ....
  update host's config-rom.

I feel such an API set would be useful. Please let me know if you have
any pointers on this (esp. if its already present). 

Dan Dennedy's post on this topic points to
http://sf.net/projects/libavc1394/. I'll take a look at that too.

Cheers,
Rampi




