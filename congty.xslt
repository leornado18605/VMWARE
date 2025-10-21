<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="msxsl"
>
    <xsl:output method="html" indent="yes"/>

    <xsl:template match="congty">
		<head>
			<style>
				.tieude{
					font-weight: bold;
					font-size: 25px;
					color: green;
					background: red;
					font-style: italic;
				}
				
			</style>
		</head>
		<html>
			<body>
				<h1 align="center">BANG LUONG THANG 11-2020</h1>
				
				<!--Cach dug foreach-->
				<!--<xsl:for-each select="donvi">
					<h2>
						Mã đơn vị: <xsl:value-of select="@madv"/>
					</h2>
					<h2>
						Tên đơn vị: <xsl:value-of select="tendv"/>
					</h2>
					<h2>
						Điện thoại: <xsl:value-of select="dienthoai"/>
					</h2>

					<p align="center">
						Danh Sách Nhân Viên
					</p>

					<table border="1" width="100%" cellspacing="0">
						<tr>
							<th class="tieude">STT</th>
							<th class="tieude">MÃ NV</th>
							<th class="tieude">HỌ TÊN</th>
							<th class="tieude">NGÀY SINH</th>
							<th class="tieude">HS LUONG</th>
							<th class="tieude">LUONG</th>
						</tr>

						<xsl:for-each select="nhanvien[hsluong>=3]">
							<tr>
								<td align="right">
									<xsl:value-of select="position()"/>
								</td>
								<td align="left">
									<xsl:value-of select="manv"/>
								</td>
								<td align="left">
									<xsl:value-of select="hoten"/>
								</td>
								<td align="left">
									<xsl:value-of select="ngaysinh"/>
								</td>
								<td align="right">
									<xsl:value-of select="hsluong"/>
								</td>
							</tr>

						</xsl:for-each>
					</table>
				</xsl:for-each>-->

				<xsl:apply-templates select="donvi"/>
				
			</body>
		</html>
    </xsl:template>

	<xsl:template match="donvi">
			<h2>
				Mã đơn vị: <xsl:value-of select="@madv"/>
			</h2>
			<h2>
				Tên đơn vị: <xsl:value-of select="tendv"/>
			</h2>
			<h2>
				Điện thoại: <xsl:value-of select="dienthoai"/>
			</h2>

			<p align="center">
				Danh Sách Nhân Viên
			</p>

			<table border="1" width="100%" cellspacing="0">
				<tr>
					<th class="tieude">STT</th>
					<th class="tieude">MÃ NV</th>
					<th class="tieude">HỌ TÊN</th>
					<th class="tieude">NGÀY SINH</th>
					<th class="tieude">HS LUONG</th>
					<th class="tieude">LUONG</th>
				</tr>
				<xsl:apply-templates select="nhanvien"/>
			</table>
	</xsl:template>

	<xsl:template match="nhanvien">
		<xsl:if test="hsluong>=3">
			<tr>
				<td align="right">
					<xsl:value-of select="position()"/>
				</td>
				<td align="left">
					<xsl:value-of select="manv"/>
				</td>
				<td align="left">
					<xsl:value-of select="hoten"/>
				</td>
				<td align="left">
					<xsl:value-of select="ngaysinh"/>
				</td>
				<td align="right">
					<xsl:value-of select="hsluong"/>
				</td>
			</tr>

			<tr>
				<td align="right">
					<xsl:value-of select="position()"/>
				</td>
				<td align="left">
					<xsl:value-of select="manv"/>
				</td>
				<td align="left">
					<xsl:value-of select="hoten"/>
				</td>
				<td align="left">
					<xsl:value-of select="ngaysinh"/>
				</td>
				<td align="right">
					<xsl:value-of select="hsluong"/>
				</td>
			</tr>

			<tr>
				<td align="right">
					<xsl:value-of select="position()"/>
				</td>
				<td align="left">
					<xsl:value-of select="manv"/>
				</td>
				<td align="left">
					<xsl:value-of select="hoten"/>
				</td>
				<td align="left">
					<xsl:value-of select="ngaysinh"/>
				</td>
				<td align="right">
					<xsl:value-of select="hsluong"/>
				</td>
			</tr>
		</xsl:if>

	</xsl:template>
</xsl:stylesheet>
