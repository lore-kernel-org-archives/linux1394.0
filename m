Subject: Re: OXFW 911 Dual IDE problem
From: Patric <pakar@imperialnet.org>
In-Reply-To: <1093092764.7775.10.camel@localhost>
References: <200408210837.i7L8bP5u019070@einhorn.in-berlin.de>
	 <1093092764.7775.10.camel@localhost>
Message-Id: <1093115156.7714.69.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 21 10:04:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, just need some pointers...

Not shure if i have understood it correctly, but when a device has
several units in it it should be passed the
UNIT_DIRECTORY_HAS_LUN_DIRECTORY flag?
Well, it seems like it never gets that flag set. (If it even should get
that flag..).
It never gets that flag set due to that kv->key.type never equals
CSR1212_KV_TYPE_DIRECTORY. Cannot find any place where the key.type gets
set to CSR1212_KV_TYPE_DIRECTORY either.


Here is a small log of the parse-loop. And as you can see that the only
time it gets to CSR1212_KV_ID_DEPENDENT_INFO and key.type is set to
someting else than 0 is when it begins the loop.



Parsed key: 0x12
Parsed key: 0x13
Unparsed key: 0x3c
Parsed key: 0x3c
Dependant info, but nothing to do with it?!?!?!
CSR1212_KV_ID_DEPENDENT_INFO
Key.Type = 1				
------------------
Comment: Should it not set kv->key.type to CSR1212_KV_TYPE_DIRECTORY
sometime now??
------------------
Parsed key: 0x14
Unparsed key: 0x3a
Parsed key: 0x3a
Unparsed key: 0x38
Parsed key: 0x38
Unparsed key: 0x39
Parsed key: 0x39
Unparsed key: 0x3b
Parsed key: 0x3b
Unparsed key: 0x3d
Parsed key: 0x3d
Dependant info, but nothing to do with it?!?!?!
CSR1212_KV_ID_DEPENDENT_INFO
Key.Type = 0
Parsed key: 0x14
Parsed key: 0x17
Parsed key: 0x1
Dependant info, but nothing to do with it?!?!?!
CSR1212_KV_ID_DEPENDENT_INFO
Key.Type = 0
Parsed key: 0x14
Parsed key: 0x17
Parsed key: 0x1


Any ideas/comments/pointers??

/Patric









