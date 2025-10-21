<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:output method="html" indent="yes"/>

	<xsl:template match="/">
		<html>
			<head>
				<meta charset="utf-8"/>
				<title>Thư viện - Danh mục sách</title>
				<style>
					body { font-family: Arial; background-color: #fdfdfd; }
					h2, h3 { text-align: center; }
					table { border-collapse: collapse; width: 80%; margin: 0 auto; }
					th, td { border: 1px solid black; padding: 8px; text-align: center; }
					th { background-color: #ffef85; font-size: 18px; }
					td { font-size: 16px; }
				</style>
			</head>

			<body>
				<h2>
					THƯ VIỆN: <xsl:value-of select="/TV/@TenTV"/>
				</h2>
				<hr/>

				<!-- Duyệt qua từng nhà xuất bản -->
				<xsl:for-each select="TV/NhaXB">
					<h3>
						Nhà xuất bản: <xsl:value-of select="@TenNXB"/>
					</h3>

					<table>
						<tr>
							<th>STT</th>
							<th>Tên sách</th>
							<th>Thể loại</th>
							<th>Số trang</th>
							<th>Giá (VNĐ)</th>
						</tr>

						<xsl:for-each select="Sach">
							<tr>
								<td>
									<xsl:value-of select="position()"/>
								</td>
								<td>
									<xsl:value-of select="TenSach"/>
								</td>
								<td>
									<xsl:value-of select="TheLoai"/>
								</td>
								<td>
									<xsl:value-of select="SoTrang"/>
								</td>
								<td>
									<xsl:choose>
										<xsl:when test="SoTrang &lt;= 100">
											<xsl:value-of select="SoTrang * 4000"/>
										</xsl:when>
										<xsl:when test="SoTrang &lt;= 150">
											<xsl:value-of select="(100 * 4000) + ((SoTrang - 100) * 3000)"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:value-of select="(100 * 4000) + (50 * 3000) + ((SoTrang - 150) * 2000)"/>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
						</xsl:for-each>
					</table>
					<br/>
					<hr/>
				</xsl:for-each>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
