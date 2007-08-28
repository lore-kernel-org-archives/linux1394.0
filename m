Date: Mon, 27 Aug 2007 19:50:06 -0700
From: Andrew Burgess <aab@cichlid.com>
Message-Id: <200708280250.l7S2o6Qf020525@cichlid.com>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>> Do you happen to know of a brand of addin card that uses a 1.1 chipset?
>> Sadly, the one I just bought is also a 6303

>I have a LaCie card that uses a TI chipset, but I don't have much more
>data than that.  I suspect different vendors switch chipsets as they
>see fit.

LaCie's website says the 800Mbit card won't ship until Sept 2007
but amazon lists it.

The 400 Mbit card looks like a VIA chipset (though I had to enlarge
the picture quite a bit)

http://www.lacie.com/products/product.htm?pid=10085

I might just wait for the software fix from you.

I didn't get very far with the libraw1394-juju

I tried just changing channels using 6200ch.c from mythtv.
The code fragment is:

   raw1394handle_t handle = raw1394_new_handle();
   if (!handle) {
      perror("Couldn't get 1394 handle");
      exit(1);
   }
   printf("handle=%p\n", handle);
   if (raw1394_set_port(handle, starting_port) < 0) {
      perror("couldn't set port");
      exit(1);
   }

and I get:

  handle=0x602010
  couldn't set port: Invalid argument

If I switch to the old libraries and drivers it does change the channel

plugreport from libiec61883-utils doesn't display anything

testlibraw shows:
  successfully got handle
  current generation number: 0
  0 card(s) found

hmmmm...

dmesg:
  Aug 27 19:39:21 cichlid kernel: firewire_ohci: Added fw-ohci device 0000:00:07.0, OHCI version 1.0
  Aug 27 19:39:21 cichlid kernel: firewire_core: created new fw device fw0 (0 config rom retries)
  Aug 27 19:39:21 cichlid kernel: firewire_core: created new fw device fw1 (0 config rom retries)
  Aug 27 19:39:21 cichlid kernel: firewire_core: phy config: card 0, new root=ffc1, gap_count=5
  Aug 27 19:39:21 cichlid kernel: ieee1394: raw1394: /dev/raw1394 device initialized

I'll continue to work on it with a clearer head in the morning.
Maybe look at the plugreport code...

Andrew



