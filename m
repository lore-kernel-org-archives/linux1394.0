Message-ID: <3E87F1CA.70505@oxsemi.com>
From: Duncan Beadnell <duncan.beadnell@oxsemi.com>
MIME-Version: 1.0
Subject: Re: sbp2 non exclusive login
References: <20030331033419.GF21545@ca-server1.us.oracle.com>
In-Reply-To: <20030331033419.GF21545@ca-server1.us.oracle.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 30 23:44:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wim Coekaerts <wim.coekaerts@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net


Wim Coekaerts wrote:
> Is there any way to detect if non exlcusive login succeeded or not ? eg
> is it possible to probe the firmware/chipset for a guarantee. we have
> had no problems what soever with the oxford911 stuff, but a number of
> other's disks with the WDC chipset etc have failed, we couldn't use them
> as shared disk. I was wodnering if there was an easy way to detect it, I
> don't have the specs right in front of me.

If you perform a "Query Login" before the "Login" you can find out how 
many concurrent logins the device supports and how many logins are 
currently active. If there are already devices logged in then an 
exclusive login would fail. If no logins are currently used then the 
exclusive login should succeed.  If a device only supports one login 
then the login is effectively exclusive whether you set the exclusive 
bit or not.

It may actually just be simpler to attempt the exclusive login and see 
if it succeeds or not.

regards,

Duncan.


-- 
Duncan Beadnell                      Email: duncan.beadnell@oxsemi.com
Senior R&D Engineer            Direct Line:         +44 (0)1235 824907
______________________________________________________________________
Oxford Semiconductor Ltd,              Switchboard: +44 (0)1235 824900
25 Milton Park,                                Fax: +44 (0)1235 821141
Abingdon, Oxfordshire,                         Web:     www.oxsemi.com
OX14 4SH, UK.





