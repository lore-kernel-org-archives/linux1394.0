Date: Tue, 4 Aug 2009 17:54:26 +0200
Subject: linux1394.org
Message-ID: <20090804155426.GV10404@ltw.loris.tv>
MIME-Version: 1.0
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!


For those of you not hanging around in #linux1394:

adi@hex:~$ host -t ns linux1394.org
Host linux1394.org not found: 3(NXDOMAIN)



adi@hex:~$ dig linux1394.org NS

; <<>> DiG 9.6.1-P1 <<>> linux1394.org NS
;; global options: +cmd
;; Got answer:
;; ->>HEADER<<- opcode: QUERY, status: NXDOMAIN, id: 62330
;; flags: qr rd ra; QUERY: 1, ANSWER: 0, AUTHORITY: 1, ADDITIONAL: 0

;; QUESTION SECTION:
;linux1394.org.                 IN      NS

;; AUTHORITY SECTION:
org.                    893     IN      SOA     a0.org.afilias-nst.info.
noc.afilias-nst.info. 2008762228 1800 900 604800 86400

;; Query time: 5 msec
;; SERVER: 141.35.1.16#53(141.35.1.16)
;; WHEN: Tue Aug  4 17:39:23 2009
;; MSG SIZE  rcvd: 94


In other words: offline. No nameservers for linux1394.org.

whois:

Domain ID:D88874106-LROR
Domain Name:LINUX1394.ORG
Created On:30-Jul-2002 17:14:30 UTC
Last Updated On:01-Aug-2009 10:07:18 UTC
Expiration Date:30-Jul-2010 17:14:30 UTC
Sponsoring Registrar:Omnis Network LLC (R101-LROR)
Status:CLIENT HOLD
Status:CLIENT TRANSFER PROHIBITED
Status:AUTORENEWPERIOD
Registrant ID:OMNIS-1214200486
Registrant Name:Ben Collins
Registrant Street1:P.O. Box 97
Registrant Street2:
Registrant Street3:
Registrant City:Ware Neck
Registrant State/Province:VA
Registrant Postal Code:23178
Registrant Country:US
Registrant Phone:+1.8048157987
Registrant Phone Ext.:
Registrant FAX:+1.8046848645
Registrant FAX Ext.:
Registrant Email:bcollins@phunnypharm.org
Admin ID:OMNIS-1214200486
Admin Name:Ben Collins
Admin Street1:P.O. Box 97
Admin Street2:
Admin Street3:
Admin City:Ware Neck
Admin State/Province:VA
Admin Postal Code:23178
Admin Country:US
Admin Phone:+1.8048157987
Admin Phone Ext.:
Admin FAX:+1.8046848645
Admin FAX Ext.:
Admin Email:bcollins@phunnypharm.org
Tech ID:OMNIS-1214200486
Tech Name:Ben Collins
Tech Street1:P.O. Box 97
Tech Street2:
Tech Street3:
Tech City:Ware Neck
Tech State/Province:VA
Tech Postal Code:23178
Tech Country:US
Tech Phone:+1.8048157987
Tech Phone Ext.:
Tech FAX:+1.8046848645
Tech FAX Ext.:
Tech Email:bcollins@phunnypharm.org
Name Server:NS1.PHUNNYPHARM.ORG
Name Server:NS.SWISSDISK.COM


I don't have no idea whether bcollins@phunnypharm.org is the valid owner
of linux1394.org or not (probably yes, google cache shows Linux related
stuff in its cache for phunnypharm.org), however, his domain isn't
reachable either.


Unfortunately, all the links to libiec61883 in the 1394wiki point to
linux1394.org. Luckily, the source code is available from Debian. ;)

(that's how I noticed the problem, I was looking for the latest upstream
version, though I still don't know if there's libiec61883-1.3 and where
to get it, except from svn.linux1394.org)


Cheerio

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver



