Date: Wed, 26 Mar 2008 16:10:15 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: firecontrol/gscanbus and juju stack
Message-ID: <20080326151015.GA11176@frolo.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi everybody,

I have tried to test my fw323-GOF800repeaters-pgrdragonfly2 setup
with the new stack.  From the kernel messages, that seems to work,
but I would like to have firecontrol and gscanbus working.

I have recompiled ilibraw1394, firecontrol and gscanbus on the computer
with the new stack compiled and running, but firecontrol and gscanbus
keep saying when started :

	couldn't get handle: No such file or directory
	This probably means that you don't have raw1394 support in the kernel
	or that you haven't loaded the raw1394 module.

Is it possible to have firecontrol and gscanbus working with the new stack
and how ?

Philippe



