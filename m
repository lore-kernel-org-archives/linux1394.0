Message-ID: <20030716081324.15314.qmail@webmail9.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: IP/1394 : MCAP implementation notes
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 01:17:19 2003
Content-type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,
While implementing multicast/MCAP support in the eth1394 driver, 
we noted
that the set_multicast_list function of the driver was never 
getting called
when applications became part of some multicast group or they 
dropped out of
a multicast group. The set_multicast_list entry point was getting 
called
only on changes to dev->flags (ifup/ifdown..) and all the time the 
mc_list
was empty.

On investigating this we found that the problem was because of the 
fact that
the eth1394 driver now registers as ARPHRD_IEEE1394 driver as 
opposed to a
ARPHRD_ETHER driver.

Now, in the kernel networking code the function which formulates 
the
mac-addr for a mcast ip-addr was not handling ARPHRD_IEEE1394. The 
function
is arp_mc_map() in net/ipv4/arp.c. Here's a snippet of the 
function with the
change we had to add :

int arp_mc_map(u32 addr, u8 *haddr, struct net_device *dev, int 
dir)
{
     switch (dev->type) {
     case ARPHRD_ETHER:
     case ARPHRD_FDDI:
     case ARPHRD_IEEE802:
         ip_eth_mc_map(addr, haddr);
         return 0;
     /* for IPv4/IEEE1394 */
     case ARPHRD_IEEE1394:
         memset(haddr, 0, dev->addr_len);
         ip_eth_mc_map(addr, haddr);
         return 0;
     case ARPHRD_IEEE802_TR:
        ..........
}

The case statement for ARPHRD_IEEE1394 was missing earlier. 
Because of which
it was not doing the right thing and ultimately the driver's
set_multicast_list() was never getting called.

Adding that case statement resolved that problem. Now the
set_multicast_list() gets called with the dev->mc_list and 
dev->mc_count
properly whenever apps join/leave multicast groups.

The query is whether the above change is correct?

Please let us know your comments.

___________________________________________________
Click below to experience Sooraj R Barjatya's latest offering
'Main Prem Ki Diwani Hoon' starring Hrithik, Abhishek
  & Kareena http://www.mpkdh.com




